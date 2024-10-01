From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix build on darwin
Date: Tue, 01 Oct 2024 01:45:13 +0000
Message-ID: <345600.c2384617262@nixpkgs.nixlore.dev>
In-Reply-To: <345600@nixpkgs.nixlore.dev>
References: <345600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345600#issuecomment-2384617262
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to rebuild swift on x86 darwin box so waiting on that before redoing the nixpkgs-review for that platform.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 345600`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ytui-music

  :white_check_mark: 116 packages built:

- adl
- ani-cli
- anilibria-winmaclinux
- anime-downloader
- anime-downloader.dist
- anki
- anki.dist
- anki.doc
- anki.man
- castero
- castero.dist
- celluloid
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- deepin.dde-gsettings-schemas
- deepin.deepin-movie-reborn
- deepin.deepin-movie-reborn.dev
- deepin.deepin-voice-note
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- finamp
- finamp.debug
- finamp.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-media-player
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jftui
- kdePackages.mpvqt
- kdePackages.mpvqt.debug
- kdePackages.mpvqt.dev
- kdePackages.mpvqt.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kdePackages.tokodon
- kdePackages.tokodon.debug
- kdePackages.tokodon.dev
- kdePackages.tokodon.devtools
- ki
- ki.dist
- klipperscreen
- libsForQt5.plasmatube (plasma5Packages.plasmatube)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- memento
- minitube
- mnemosyne
- mnemosyne.dist
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- mpvScripts.inhibit-gnome
- mpvScripts.mpris
- mpvpaper
- musicpod
- musicpod.debug
- musicpod.pubcache
- photoqt
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist
- python311Packages.mpv
- python311Packages.mpv.dist
- python312Packages.flet
- python312Packages.flet-runtime
- python312Packages.flet-runtime.dist
- python312Packages.flet.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- qimgv
- radio-cli
- radioboat
- somafm-cli
- spotube
- stremio
- sublime-music
- sublime-music.dist
- subtitleedit
- supersonic
- supersonic-wayland
- svp
- termusic
- tomato-c
- tsukimi
- wiliwili
- wtwitch
- youtube-tui
- ytfzf

---
### `aarch64-darwin`

  :fast_forward: 28 packages marked as broken and skipped:

- anilibria-winmaclinux
- anki
- anki.dist
- anki.doc
- anki.man
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- ki
- ki.dist
- libsForQt5.tokodon
- mnemosyne
- mnemosyne.dist
- mpc-qt
- plasma5Packages.tokodon
- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist
- python312Packages.flet
- python312Packages.flet-runtime
- python312Packages.flet-runtime.dist
- python312Packages.flet.dist
- sublime-music
- sublime-music.dist
- ytui-music

  :x: 3 packages failed to build:

- gonic
- hydrus
- hydrus.doc

  :white_check_mark: 32 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- ff2mpv-go
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- invidtui
- klipperscreen
- mov-cli
- mov-cli.dist
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- pipe-viewer
- pipe-viewer.devdoc
- python311Packages.mpv
- python311Packages.mpv.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- somafm-cli
- subtitleedit
- supersonic
- termusic
- tomato-c
- wtwitch
- youtube-tui
- ytfzf
