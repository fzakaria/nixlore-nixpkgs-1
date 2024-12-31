From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next-24.11 iteration 2 - 2024-12-31
Date: Tue, 31 Dec 2024 14:36:40 +0000
Message-ID: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next-24.11/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-24.11-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next-24.11
  https://hydra.nixos.org/jobset/nixos/staging-next-24.11-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next-24.11: https://github.com/NixOS/nixpkgs/pull/356895
- next staging-next-24.11: https://github.com/NixOS/nixpkgs/pull/375351

##### Important breakages
- [x] `llvm_*` [tests time out on x86_64-darwin](#issuecomment-2573429452)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/369690
base-commit: 91d6eafe761e330614b54d749ec28bf36b4462b6
