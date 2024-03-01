From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2024-03-01
Date: Fri, 01 Mar 2024 08:43:48 +0000
Message-ID: <292500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292500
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
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/289734
- - - 
##### Mass breakages
- [x] libbacktrace is failing since [xz: 5.4.6 -> 5.6.0](https://github.com/NixOS/nixpkgs/pull/291205#issuecomment-1974838835); https://github.com/ianlancetaylor/libbacktrace/issues/118;


(will be edited based on progress)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292500
base-commit: f98a3ccfa6faa5da98aa361835f005fc9a148f5d
