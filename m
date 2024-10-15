From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Tue, 15 Oct 2024 23:53:41 +0000
Message-ID: <343743.c2415359873@nixpkgs.nixlore.dev>
In-Reply-To: <343743@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2415359873
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh actually I ran it again and no problems this time. Seems to have been a one-off thing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 343743`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- faust2alqt
- faust2alsa
- faust2jack
- faust2jaqt
- faust2sc

  :white_check_mark: 20 packages built:

- binaryen
- emscripten
- faust (faust2)
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- pagefind
- python311Packages.rerun-sdk
- python311Packages.rerun-sdk.dist
- pyt
- python312Packages.rerun-sdk.dist
- rerun
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_15
- teleport_15.client
- tinygo
- vlang
