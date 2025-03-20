From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.36 -> 1.37.1.2
Date: Thu, 20 Mar 2025 13:32:32 +0000
Message-ID: <391553.c2740473129@nixpkgs.nixlore.dev>
In-Reply-To: <391553@nixpkgs.nixlore.dev>
References: <391553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391553#issuecomment-2740473129
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391553`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/13969305818

---
### `x86_64-linux`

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
### `aarch64-linux`

  :x: 7 packages failed to build:

- autofs5
- freeipa
- singularity
- sssd
- tests.devShellTools.nixos
- udocker
- udocker.dist

  :white_check_mark: 7 packages built:

- apkg
- apkg.dist
- apptainer
- apptainer-overriden-nixos
- fakeroot
- hylafaxplus
- singularity-overriden-nixos

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.devShellTools.nixos

  :white_check_mark: 3 packages built:

- apkg
- apkg.dist
- fakeroot

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.devShellTools.nixos

  :white_check_mark: 3 packages built:

- apkg
- apkg.dist
- fakeroot
