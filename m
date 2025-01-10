From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] haskellPackages.lukko: fix ofd locking on 32bit Linux platforms
Date: Fri, 10 Jan 2025 15:17:52 +0000
Message-ID: <372642.r2542696733@nixpkgs.nixlore.dev>
In-Reply-To: <372642@nixpkgs.nixlore.dev>
References: <372642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372642#pullrequestreview-2542696733
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372642`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- stack2nix

  :white_check_mark: 20 packages built:

- cabal-install
- cachix (cachix.bin ,cachix.doc)
- changelog-d
- devenv
- haskell-ci
- hci
- hercules-ci-agent
- pre-commit
- pre-commit.dist
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- stack
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

I also tried to get `nixpkgs-review` to build packages for `i686-linux`, but [it didn’t work](https://github.com/Mic92/nixpkgs-review/issues/456). As a workaround, I manually ran `nix-build -A pkgsi686Linux.haskellPackages.hackage-security`, and it built successfully.

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
