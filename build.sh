#!/bin/bash
# 게임 파일(casino.html)에 휴대폰 웹앱용 머리말을 붙여 index.html을 만든다.
# 사용: ./build.sh <casino.html 경로>
set -e
cd "$(dirname "$0")"
SRC="${1:?casino.html 경로를 넣으세요}"
{
cat <<'HEAD'
<!doctype html>
<html lang="ko">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex, nofollow">
<meta name="theme-color" content="#070a09">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black">
<meta name="apple-mobile-web-app-title" content="심야 카지노">
<link rel="manifest" href="manifest.webmanifest">
<link rel="apple-touch-icon" href="icons/apple-touch-icon.png">
<link rel="icon" type="image/png" href="icons/icon-192.png">
HEAD
cat "$SRC"
cat <<'TAIL'
<script>
if ("serviceWorker" in navigator && location.protocol === "https:") navigator.serviceWorker.register("sw.js");
</script>
TAIL
} > index.html
echo "index.html 만듦"
