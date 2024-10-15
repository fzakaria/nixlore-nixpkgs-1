From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2024-10-15
Date: Tue, 15 Oct 2024 16:45:55 +0000
Message-ID: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the last iteration that can contain breaking changes to [release-critical packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html).

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/343421
##### Important breakages
- [x] installer tests [more below](#issuecomment-2441081863)
- [x] virtualbox [more below](#issuecomment-2449688111)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/348827
base-commit: 8c7be35ba5d40d8fbd3c05549fe8480e23722d92
