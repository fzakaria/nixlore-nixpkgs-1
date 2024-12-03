From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 18:56:12 +0000
Message-ID: <330751.c2515348370@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515348370
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ rg -F 'set +e' -l --sort=path
ci/eval/default.nix
nixos/modules/services/backup/btrbk.nix
nixos/modules/services/mail/spamassassin.nix
nixos/modules/services/misc/ollama.nix
nixos/modules/services/networking/jibri/default.nix
nixos/modules/system/activation/lib/test.sh
nixos/modules/virtualisation/nixos-containers.nix
pkgs/build-support/checkpoint-build.nix
pkgs/build-support/docker/default.nix
pkgs/build-support/fetchpatch/default.nix
pkgs/build-support/rust/build-rust-crate/configure-crate.nix
pkgs/build-support/testers/hasPkgConfigModules/tester.nix
pkgs/by-name/ax/ax25ms/package.nix
pkgs/by-name/da/darling/package.nix
pkgs/by-name/de/devmode/package.nix
pkgs/by-name/fl/fluxcd/update.sh
pkgs/by-name/ni/nixos-install/nixos-install.sh
pkgs/by-name/sc/scion/package.nix
pkgs/development/compilers/factor-lang/factor99.nix
pkgs/development/python-modules/invisible-watermark/tests/cli.nix
pkgs/development/python-modules/semgrep/update.sh
pkgs/misc/my-env/default.nix
pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
pkgs/os-specific/linux/systemd/default.nix
pkgs/test/build-environment-info/default.nix
pkgs/test/texlive/default.nix
pkgs/top-level/nixpkgs-basic-release-checks.nix
```

It's a list, but not that bad.
