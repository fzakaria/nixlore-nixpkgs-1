From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust2: fix cross / strictDeps build
Date: Tue, 07 Jan 2025 14:53:44 +0000
Message-ID: <370582.r2534544711@nixpkgs.nixlore.dev>
In-Reply-To: <370582@nixpkgs.nixlore.dev>
References: <370582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370582#pullrequestreview-2534544711
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370582`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus

  :x: 2 packages failed to build:

- faust2csound
- magnetophonDSP.VoiceOfFaust

  :white_check_mark: 25 packages built:

- faust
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
- tambura

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
