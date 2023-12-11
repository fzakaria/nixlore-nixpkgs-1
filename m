From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] node 20 fixes
Date: Mon, 11 Dec 2023 11:39:28 +0000
Message-ID: <273521.c1849899238@nixpkgs.nixlore.dev>
In-Reply-To: <273521@nixpkgs.nixlore.dev>
References: <273521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273521#issuecomment-1849899238
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273521` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus

  7 packages failed to build:

- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.doc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- magnetophonDSP.VoiceOfFaust

  37 packages built:

- akkoma-frontends.admin-fe
- binaryen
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
- guitarix
- kapitonov-plugins-pack
- lldap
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
- pagefind
- tambura
- tinygo
- vlang
- zrythm
