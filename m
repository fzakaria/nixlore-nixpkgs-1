From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2jack: fix strictDeps build, magnetophonDSP.VoiceOfFaust: disable PIE hardening
Date: Tue, 07 Jan 2025 09:47:06 +0000
Message-ID: <370993.r2533859345@nixpkgs.nixlore.dev>
In-Reply-To: <370993@nixpkgs.nixlore.dev>
References: <370993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370993#pullrequestreview-2533859345
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

AFAICT the build failure of magnetophonDSP.VoiceOfFaust is due to mrpeach, fixed in https://github.com/NixOS/nixpkgs/pull/371495

--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
magnetophonDSP.ConstantDetuneChorus

2 packages failed to build:
faust2csound magnetophonDSP.VoiceOfFaust

18 packages built:
faust2alqt faust2alsa faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faustPhysicalModeling magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand mooSpace tambura

error: build log of '/nix/store/6vallp6ngqcrj8mhb0vxab6lxim7aqaw-faust2csound-2.74.6.drv^*' is not available
error: build log of '/nix/store/lwmn1xg2bqd7jy4z34w16iqwzs8xyyd8-faust2csound-2.74.6' is not available
error: build log of '/nix/store/rbq80gsnilnd1vypq902xcmzmzhxm83p-VoiceOfFaust-1.1.5.drv^*' is not available
error: build log of '/nix/store/rn8gxicxlb26mdd6f41l4vlcb9y4wkzs-VoiceOfFaust-1.1.5' is not available
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370993`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus

  :x: 2 packages failed to build:

- faust2csound
- magnetophonDSP.VoiceOfFaust

  :white_check_mark: 18 packages built:

- faust2alqt
- faust2alsa
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faustPhysicalModeling
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- tambura

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
