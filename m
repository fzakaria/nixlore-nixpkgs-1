From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: trakt-scrobbler and python312Packages.urlmatch
Date: Tue, 26 Nov 2024 01:47:57 +0000
Message-ID: <359167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

Trakt scrobbler is a python package that allows you to sync movies on your computer to the trakt.tv api. It runs a daemon, and scans video players like mpv or vlc for videos, and then uses guessit on the file name to find the appropriate title and syncs your progress with the trakt.tv api. Python312Packages.urlmatch is a necessary dependency of trakt-scrobbler which also helps resolve the the appropriate title from urls. 

iamkroot/trakt-scrobbler
https://github.com/iamkroot/trakt-scrobbler
License: gpt2Only 

jessepollak/urlmatch
https://github.com/jessepollak/urlmatch
License: asl20

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359167
