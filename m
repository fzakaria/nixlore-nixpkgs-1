From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] k3s_1_24, k3s_1_25: remove
Date: Wed, 13 Mar 2024 15:12:40 +0000
Message-ID: <295626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295626
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s_1_24, k3s_1_25: remove
  - Release note of removal:
    https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md?plain=1#L362
  - Future reminder: Add a deprecation alias for each package.

k3s_1_26, k3s_1_27, k3s_1_28: notify removal
- `rl-2311` did not notify the removal of k3s_1_26, k3s_1_27, k3s_1_28 k3s versions.
  - This notification needs to happen so these packages can be removed.
  - Because of that, the deprecation of these packages should happen in `rl-2405` release. 
  - The removal of these packages should happen after `rl-2405` release.
- I have updated note in `rl-2405` to notify of removal of legacy (k3s_1_26, k3s_1_27, k3s_1_28) packages.

Release process documentation:
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/README.md

Please let me know if this makes sense. I'm figuring things out along the way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295626
base-commit: 064bd955a09bb8d24c4141c48c639d45027c2890
