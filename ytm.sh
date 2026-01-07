#!/bin/bash
# YouTube Music downloader (최고 음질 + 메타데이터 + 앨범아트)

ytm() {
  local output_dir="/storage/emulated/0/Music/Samsung"
  mkdir -p "$output_dir"

  yt-dlp \
    -x \
    --audio-format mp3 \
    --audio-quality 0 \
    --embed-metadata \
    --embed-thumbnail \
    --ppa "EmbedThumbnail+ffmpeg_o:-c:v mjpeg -vf crop=\"'if(gt(ih,iw),iw,ih)':'if(gt(iw,ih),ih,iw)'\"" \
    --add-metadata \
    --parse-metadata "%(title)s:%(meta_title)s" \
    --parse-metadata "%(uploader)s:%(meta_artist)s" \
    --age-limit 99 \
    -o "$output_dir/%(title)s.%(ext)s" \
    "$1"
}

# 직접 실행 시
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  ytm "$1"
fi
