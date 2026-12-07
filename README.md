# LaySnap 📱

A lightweight Zsh script to capture Android screen UI hierarchies using ADB and UIAutomator.

LaySnap makes it easier to collect XML dumps of multiple Android app screens for UI inspection, testing, and analysis.

## Features

- Capture Android UI hierarchy using ADB.
- Save each screen as a separate XML file.
- Assign custom names to captured screens.
- Create a new output folder or use an existing one.
- Capture multiple screens in a single session.
- Simple interactive terminal interface.

## Requirements

- Android device
- ADB (Android Debug Bridge)
- Zsh shell
- USB debugging enabled on your Android device

## Installation

```bash
git clone https://github.com/swaroopwayadande/laysnap.git
cd laysnap
```

Make the script executable:

```bash
chmod +x dump_screens.sh
```

## Usage

Run the script:

```bash
./dump_screens.sh
```

1. Choose whether to create a new folder or use an existing folder.
2. Connect your Android device with USB debugging enabled.
3. Enter a name for the screen you want to capture.
4. Navigate to that screen on your device.
5. Press ENTER to capture its UI hierarchy.
6. Repeat for additional screens.
7. Type `exit` to finish.

## Output

Each captured screen is saved as an XML file using its assigned name.

Example:

```text
screens/
├── login.xml
├── dashboard.xml
├── settings.xml
└── profile.xml
```

## Use Cases

- Android application UI inspection
- UI hierarchy analysis
- Mobile application testing
- Accessibility testing preparation
- Collecting screen data for further analysis

## Author

**Swaroop Wayadande**

GitHub: [@swaroopwayadande](https://github.com/swaroopwayadande)

---

*LaySnap — Capture. Inspect. Analyze.*
