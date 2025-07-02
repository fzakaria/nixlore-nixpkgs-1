From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 02 Jul 2025 18:56:29 +0000
Message-ID: <419026.r2980274596@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#pullrequestreview-2980274596
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this with my system, which [uses](https://github.com/MattSturgeon/nix-config/blob/4c0c5447ce5fd2b49e6d2fe0d0a0893ecf6a46d7/modules/home-manager/intellij.nix#L23) `addPlugins` on `idea-community-bin`.
```sh
sudo nixos-rebuild switch \
  --flake 'github:MattSturgeon/nix-config' \
  --override-input nixpkgs 'github:NixOS/nixpkgs?ref=pull/419026/merge'
```
Intellij seems to launch and run fine.

---

I also ran nixpkgs-review:

## `nixpkgs-review` result for [#419026](https://github.com/NixOS/nixpkgs/pull/419026)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419026`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/16032474545

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 10 packages built:

- jetbrains.clion
- jetbrains.dataspell
- jetbrains.goland
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 10 packages built:

- jetbrains.clion
- jetbrains.dataspell
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- jetbrains.clion
- jetbrains.dataspell
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- jetbrains.clion
- jetbrains.dataspell
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
