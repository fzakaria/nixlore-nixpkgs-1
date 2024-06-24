From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2024-06-24
Date: Mon, 24 Jun 2024 10:31:55 +0000
Message-ID: <322145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322145
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/316075
##### Mass breakages
- [x] binutils on darwin https://hydra.nixos.org/build/264347232
  https://github.com/NixOS/nixpkgs/pull/322388
- [x] glib on darwin
  https://github.com/NixOS/nixpkgs/pull/322988

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322145
base-commit: 719302e0ecc0c43b445ecd11ae2525eb2d1e8290
