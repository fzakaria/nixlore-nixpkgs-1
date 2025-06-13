From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] nixpkgs-review: 3.2.0 -> 3.4.0
Date: Fri, 13 Jun 2025 17:09:05 +0000
Message-ID: <416491.c2970991987@nixpkgs.nixlore.dev>
In-Reply-To: <416491@nixpkgs.nixlore.dev>
References: <416491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416491#issuecomment-2970991987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416491`
Commit: `afb8621e870e86bfaa4e0d2d7f0dbe67980da361`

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
<pre>https://cache.nixos.org/fqgvc6zxn98jgq3z9wldfwlm8kwp171w.narinfo
https://nix-community.cachix.org/fqgvc6zxn98jgq3z9wldfwlm8kwp171w.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/sccw2h1lzqwd11q0y0qc3v24zwl653if-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Building subPackage ./cmd/kcl
# kcl-lang.io/cli/cmd/kcl
link: duplicated definition of symbol dlopen, from github.com/ebitengine/purego and github.com/ebitengine/purego</pre>
