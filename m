From: "codingcoffee" <codingcoffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cloud-init: 24.2 -> 24.3
Date: Thu, 21 Nov 2024 07:21:16 +0000
Message-ID: <357780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357780
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


meta.changelog for cloud-init is: https://github.com/canonical/cloud-init/raw/24.3/ChangeLog

Current version of `cloud-init` (24.2) has a version parsing issue for btrfs filesystems (https://github.com/canonical/cloud-init/issues/5614). The fix was added in version 24.3 (https://github.com/canonical/cloud-init/pull/5618). Currently the `cloud-init` service is failing on btrfs file systems.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357780
base-commit: 6735eef1b1b5952879e65cf2360ff467d2a97c1a
