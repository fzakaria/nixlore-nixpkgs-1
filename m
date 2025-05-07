From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2025-05-07
Date: Wed, 07 May 2025 06:52:47 +0000
Message-ID: <404858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404858
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the [25.05 schedule](https://github.com/NixOS/nixpkgs/issues/390768):
- this iteration shouldn't contain any breaking changes; though DEs have an exception and in particular we got a [major GNOME upgrade](https://github.com/NixOS/nixpkgs/pull/386514)
- it will be the last iteration that reaches 25.05, though we'll be having `staging-next-25.05` iterations later as usual

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/401526
- next staging-next: #412425

##### Important breakages
_nothing notable so far_

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404858
base-commit: ae4459d5c9c4ba7886a4d5d24ce5c88605e82994
