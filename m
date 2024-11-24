From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Sun, 24 Nov 2024 23:52:34 +0000
Message-ID: <355122.c2496395712@nixpkgs.nixlore.dev>
In-Reply-To: <355122@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#issuecomment-2496395712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `darwin`:
```
Running phase: unpackPhase
unpacking source archive /nix/store/zws0r2hj1nhlzv9givcwqnanawfknc2d-source
source root is source
Running phase: patchPhase
applying patch /nix/store/4s22pi3lr4k97pjdj3m8ssc0n0q152rk-0001-Do-not-download-sources-in-cmake.patch
patching file CMakeLists.txt
applying patch /nix/store/ymmd09llwrsxbdzm5hbswkcawrhwy2d4-0002-Do-not-download-sources-in-cmake.patch
patching file src/solvers/CMakeLists.txt
substituteStream() in derivation cbmc-6.4.0: ERROR: pattern gcc doesn't match anything in file 'scripts/bash-autocomplete/extract_switches.sh'
```
