From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.36 -> 1.37.1.2
Date: Wed, 14 May 2025 18:52:29 +0000
Message-ID: <391553.c2881214872@nixpkgs.nixlore.dev>
In-Reply-To: <391553@nixpkgs.nixlore.dev>
References: <391553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391553#issuecomment-2881214872
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391553`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/15027539546

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 16 packages built:

- apkg
- apkg.dist
- apptainer
- apptainer-overriden-nixos
- autofs5
- fakeroot
- freeipa
- hylafaxplus
- singularity
- singularity-overriden-nixos
- sssd
- tests.devShellTools.nixos
- udocker
- udocker.dist
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

---
### `aarch64-linux` (sandbox = true)

  :x: 5 packages failed to build:

- autofs5
- freeipa
- singularity-overriden-nixos
- sssd
- tests.devShellTools.nixos

  :white_check_mark: 9 packages built:

- apkg
- apkg.dist
- apptainer
- apptainer-overriden-nixos
- fakeroot
- hylafaxplus
- singularity
- udocker
- udocker.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- apkg
- apkg.dist
- fakeroot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- apkg
- apkg.dist
- fakeroot
