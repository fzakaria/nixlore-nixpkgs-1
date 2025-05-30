From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2025-05-30
Date: Fri, 30 May 2025 17:27:29 +0000
Message-ID: <412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first iteration after 25.05 branch-off, and it has more changes than usual.

We ended up including `staging` changes up to 2025-06-08.

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/404858
##### Important breakages

- [x] `gcc` on aarch64-darwin, blocking ~1.8k jobs
  https://github.com/NixOS/nixpkgs/pull/410319#issuecomment-2926918615

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412425
base-commit: 987c653d6844db92393580c9e082d46d2aa5ca4b
