From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] npmHooks.npmInstallHook: avoid script output in npm pack command
Date: Mon, 13 Nov 2023 23:48:07 +0000
Message-ID: <267310.c1809313313@nixpkgs.nixlore.dev>
In-Reply-To: <267310@nixpkgs.nixlore.dev>
References: <267310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267310#issuecomment-1809313313
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267310 --extra-nixpkgs-config '{ allowUnfree = false; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- audiobookshelf
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.doc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- faustStk
- magnetophonDSP.ConstantDetuneChorus

  98 packages built:

- activitywatch
- ansible-language-server
- antora
- ariang
- authelia
- aw-server-rust
- bitwarden
- cdxgen
- cz-cli
- docker-compose-language-service
- dot-language-server
- emscripten
- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.zlib
- faust
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- forgejo
- forgejo.data
- google-clasp
- guitarix
- hred
- iosevka
- iosevka-comfy.comfy
- iosevka-comfy.comfy-duo
- iosevka-comfy.comfy-fixed
- iosevka-comfy.comfy-motion
- iosevka-comfy.comfy-motion-duo
- iosevka-comfy.comfy-motion-fixed
- iosevka-comfy.comfy-wide
- iosevka-comfy.comfy-wide-duo
- iosevka-comfy.comfy-wide-fixed
- iosevka-comfy.comfy-wide-motion
- iosevka-comfy.comfy-wide-motion-duo
- iosevka-comfy.comfy-wide-motion-fixed
- jellyfin
- jellyfin-media-player
- jellyfin-web
- kapitonov-plugins-pack
- kaufkauflist
- kavita
- lv_img_conv
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- memos
- mirakurun
- mongosh
- mooSpace
- mpvScripts.webtorrent-mpv-hook
- nest-cli
- newman
- node-manta
- open-music-kontrollers.mephisto
- open-stage-control
- osmtogeojson
- paperless-ngx
- photoprism
- pnpm-lock-export
- pyCA
- pyCA.dist
- resumed
- sharing
- slskd
- sunshine
- tambura
- terminal-stocks
- thelounge
- torq
- triton
- twspace-crawler
- uptime-kuma
- vencord
- vencord-web-extension
- vieb
- vsce
- vscode-extensions.vadimcn.vscode-lldb
- yarn-lock-converter
- zigbee2mqtt
- zinc
- zrythm
