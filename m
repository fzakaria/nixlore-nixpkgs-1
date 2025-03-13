From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.77.3 -> 2.79.3
Date: Thu, 13 Mar 2025 13:23:00 +0000
Message-ID: <389334.r2681894995@nixpkgs.nixlore.dev>
In-Reply-To: <389334@nixpkgs.nixlore.dev>
References: <389334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389334#pullrequestreview-2681894995
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs!  (didn't run everything though.)

--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
magnetophonDSP.ConstantDetuneChorus

27 packages built:
faust faust2alqt faust2alsa faust2csound faust2firefox faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faust2sc faustPhysicalModeling faustlive guitarix kapitonov-plugins-pack magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.VoiceOfFaust magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand mooSpace open-music-kontrollers.mephisto tambura

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389334`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus

  :white_check_mark: 27 packages built:

- faust (faust2)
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
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
