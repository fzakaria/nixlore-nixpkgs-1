From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfn-electron: init at 2.1.2
Date: Sun, 10 Nov 2024 14:29:10 +0000
Message-ID: <353887.c2466757781@nixpkgs.nixlore.dev>
In-Reply-To: <353887@nixpkgs.nixlore.dev>
References: <353887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353887#issuecomment-2466757781
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353887`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gfn-electron

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gfn-electron
```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
  • electron-builder  version=24.13.3 os=6.11.5-zen1
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • rebuilding native dependencies  dependencies=register-scheme@0.0.2 platform=linux arch=arm64
  • packaging       platform=linux arch=arm64 electron=33.0.2 appOutDir=dist/linux-arm64-unpacked
  • copying Electron  source=/nix/store/lb8qbzjfpkh0j4ngl4kgmbq2sagq92sj-electron-unwrapped-33.0.2/libexec/electron destination=/build/source/dist/linux-arm64-unpacked
  • asar usage is disabled — this is strongly not recommended  solution=enable asar and use asarUnpack to unpack files that must be externally available
  • asar usage is disabled — this is strongly not recommended  solution=enable asar and use asarUnpack to unpack files that must be externally available
buildPhase completed in 35 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
cp: cannot stat 'dist/linux-unpacked': No such file or directory
```
---
### `aarch64-darwin`
