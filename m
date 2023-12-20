From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-12-20
Date: Wed, 20 Dec 2023 11:12:03 +0000
Message-ID: <275620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620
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
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/271377
- - - 
##### Mass breakages
(will be edited based on progress)

- libxml2 reorganized headers. The change was mostly reverted but some patches might be still needed to be cherry-picked from https://github.com/NixOS/nixpkgs/pull/269060

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275620
base-commit: 9d0a9dca6e2814a460ea7f03adabb2b9e3971bcf
