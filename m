From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Sat, 13 Jul 2024 00:58:05 +0000
Message-ID: <326633.r2175962172@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#pullrequestreview-2175962172
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.VoiceOfFaust

  37 packages failed to build:

- emscripten
- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.doc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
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
- guitarix
- kapitonov-plugins-pack
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- rerun
- tambura

  9 packages built:

- binaryen
- lldap
- pagefind
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_15
- teleport_15.client
- tinygo
- vlang
