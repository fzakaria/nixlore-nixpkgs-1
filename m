From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: fix strictDeps build
Date: Sat, 04 Jan 2025 09:35:19 +0000
Message-ID: <370303.c2570978624@nixpkgs.nixlore.dev>
In-Reply-To: <370303@nixpkgs.nixlore.dev>
References: <370303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370303#issuecomment-2570978624
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370303`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus

  :x: 4 packages failed to build:

- faust2csound
- magnetophonDSP.VoiceOfFaust
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist

  :white_check_mark: 38 packages built:

- binaryen
- emscripten
- faust (faust2)
- faust2alqt
- faust2alsa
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
- rerun
- tambura
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_15
- teleport_15.client
- tetrio-plus
- tinygo
- tpsecore
- vlang
