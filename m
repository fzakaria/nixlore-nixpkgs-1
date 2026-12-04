From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2026-12-04 (not a full one)
Date: Fri, 04 Dec 2026 11:43:49 +0000
Message-ID: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114349.8sZXeZte_1EalgRTmGJxX0eWBzdGdAGZrFi_cHt8NZg@z>

This isn't a usual staging-next.  Basically it picks [the last `staging-next-26.11`](https://github.com/NixOS/nixpkgs/pull/592855).  As 26.11 and unstable shouldn't differ by a large amount of rebuilds yet, this should be a relatively cheap way of getting many (security) fixes.

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/tested#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/588926#issuecomment-7094839905

##### Important breakages
_nothing so far :-)_

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597473
base-commit: 46d31243a813d1a664d4108a0a13e8c6342541ea
