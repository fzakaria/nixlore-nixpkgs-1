From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [WIP] glog: 0.6.0 -> 0.7.1
Date: Thu, 17 Oct 2024 02:35:39 +0000
Message-ID: <349183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349183
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# WIP. This became research, lots of problems. Please, ignore.

[WIP] glog: 0.6.0 -> 0.7.1

- glog: pkgs/by-name migration
- glog: Enable pkg-config files
- glog: 0.6.0 -> 0.7.1
- python3Packages.opensfm: fix build for glog 0.7.1
- lomiri.trust-store: fix build for glog 0.7.1
- caffe: fix build for glog 0.7.1
- folly: Fix build with glog >= 0.7.0

Closes #289608

# WIP. This is research, lots of problems. Please, wait.

I think the solution found for workaround is wrong. It shouldn't be necessary for all packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349183
base-commit: 5760b1796c1e7f0c833b634f444f14724d49b949
