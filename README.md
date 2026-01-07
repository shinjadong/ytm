# ytm - YouTube Music Downloader

yt-dlp wrapper for downloading YouTube music as high-quality MP3 with embedded metadata and album art.

## Features

- Highest quality MP3 (320kbps)
- Embedded metadata (title, artist)
- Embedded album artwork (square cropped)
- Age restriction bypass

## Requirements

- yt-dlp
- ffmpeg

## Installation

### Termux
```bash
pkg install yt-dlp ffmpeg
```

### Usage as function (add to .bashrc)
```bash
source ytm.sh
ytm "https://youtu.be/VIDEO_ID"
```

### Usage as script
```bash
chmod +x ytm.sh
./ytm.sh "https://youtu.be/VIDEO_ID"
```

## Output

Files are saved to `/storage/emulated/0/Music/Samsung/`
