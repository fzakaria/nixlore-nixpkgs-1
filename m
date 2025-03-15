From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Sat, 15 Mar 2025 21:40:59 +0000
Message-ID: <389107.c2727011842@nixpkgs.nixlore.dev>
In-Reply-To: <389107@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#issuecomment-2727011842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389107`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- alcom
- alexandria
- aonsoku
- cinny-desktop
- en-croissant
- fedistar
- gale
- gg-jj
- gitbutler
- insulator2
- modrinth-app
- modrinth-app-unwrapped
- mouse-actions-gui
- pot
- quantframe
- readest
- restic-browser
- rquickshare
- rquickshare-legacy
- slimevr
- surrealist
- treedome
- wealthfolio

---

I get lots of those errors:
```
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/3wm0109sc7wac1bcyk1p6m2falrvkq5i-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
tauriDisableUpdaterHook
jq: error: syntax error, unexpected QQSTRING_START, expecting '}' (Unix shell quoting issues?) at <top-level>, line 1:
.plugins.updater = {pubkey": "", "endpoints": []} |
jq: 1 compile error
```
