# Quick Shutdown Timer

Shut down, restart or sleep your PC after a set number of minutes, with one-click cancel.

## Features

- Shutdown, restart or sleep after 1-600 minutes
- Cancel a scheduled shutdown or restart any time
- Input is validated, so a wrong number never breaks it

## Usage

1. Double-click `Quick_Shutdown_Timer.bat`.
2. Pick shutdown, restart or sleep.
3. Type the number of minutes.

## Requirements

- Windows 10 or 11 (most tools also work on Windows 7/8)
- PowerShell (included with Windows)
- No administrator rights needed

## Safety

- Nothing happens until you enter a time.
- Shutdown and restart can be cancelled with option 4 (or `shutdown /a`).
- Sleep mode needs this window to stay open. Press Ctrl+C to cancel it.

## Troubleshooting

| Problem | Fix |
|---|---|
| Could not schedule it | A shutdown is already pending. Choose option 4 to cancel it first. |

## License

MIT
