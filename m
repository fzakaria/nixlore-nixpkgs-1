From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 3.2.0 -> 3.3.0
Date: Tue, 20 May 2025 15:11:44 +0000
Message-ID: <409090.c2894792210@nixpkgs.nixlore.dev>
In-Reply-To: <409090@nixpkgs.nixlore.dev>
References: <409090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409090#issuecomment-2894792210
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409090`
Commit: `92915181c8ef90a6f8e756745a52e23e7c7664f3`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- chirpstack-concentratord
- gcalcli
- gcalcli.dist
- kcl
- mlv-app
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- sus-compiler

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- chirpstack-concentratord
- gcalcli
- gcalcli.dist
- kcl
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- sus-compiler

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- kcl

  :white_check_mark: 7 packages built:

- gcalcli
- gcalcli.dist
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- sus-compiler

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- gcalcli
- gcalcli.dist
- kcl
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- sus-compiler

---

Error logs: `x86_64-darwin`

kcl
<pre>copying path '/nix/store/0jv69ssy3yd8g5pk1r7mbbdx8zccvmbd-kclvm-0.11.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2pcwhdffwcbkglkfc22j8mrcpwxazg6b-kclvm_cli-0.11.0' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/sccw2h1lzqwd11q0y0qc3v24zwl653if-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/kcl
# kcl-lang.io/cli/cmd/kcl
link: duplicated definition of symbol dlopen, from github.com/ebitengine/purego and github.com/ebitengine/purego</pre>
