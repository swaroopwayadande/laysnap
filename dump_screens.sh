#!/usr/bin/env zsh

echo "=============================="
echo "📱 ADB Multi-Screen UI Dumper"
echo "=============================="

# Ask for folder choice
echo "\n📂 Do you want to create a new folder? (y/n)"
read choice

if [[ "$choice" == "y" || "$choice" == "Y" ]]; then
  echo "Enter new folder name:"
  read folder
  mkdir -p "$folder" || { echo "❌ Failed to create folder"; exit 1; }
  cd "$folder" || { echo "❌ Cannot enter folder"; exit 1; }
else
  echo "Enter existing folder path:"
  read folder
  cd "$folder" || { echo "❌ Invalid path"; exit 1; }
fi

echo "\n🚀 Setup complete!"
echo "👉 Make sure your phone is connected and USB debugging is ON"
echo "\nType 'exit' anytime to stop\n"

# Continuous capture loop
while true
do
  echo "----------------------------------"
  echo "📱 Enter screen name:"
  read name

  # Exit condition
  if [[ "$name" == "exit" ]]; then
    echo "\n🛑 Stopping script..."
    break
  fi

  # Clean filename
  filename="${name// /_}.xml"

  # Wait before scanning
  echo "👉 Adjust your phone to '$name' screen"
  echo "👉 Press ENTER to capture..."
  read

  echo "⏳ Capturing UI..."

  # Dump and pull
  adb shell uiautomator dump /sdcard/$filename >/dev/null 2>&1
  adb pull /sdcard/$filename >/dev/null 2>&1

  # Check result
  if [[ -f "$filename" ]]; then
    echo "✅ Saved: $filename"
  else
    echo "❌ Failed to capture screen. Check ADB connection."
  fi
done

echo "\n🎉 All screens captured successfully!"
echo "📂 Files saved in: $(pwd)"
