From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux/common-config: enable options needed to use sched-ext schedulers
Date: Mon, 28 Oct 2024 20:37:41 +0000
Message-ID: <351977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351977
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sched-ext support has been merged to 6.12 tree, this commit enables the feature accross Nixpkgs kernels 6.12+.

Docs: https://www.kernel.org/doc/html/v6.12-rc2/scheduler/sched-ext.html#switching-to-and-from-sched-ext

### Possible regressions

`tests.installer.simpleUefiSystemdBoot.x86_64-linux` may fail, see https://github.com/NixOS/nixpkgs/issues/79304.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351977
base-commit: e1264f94d8e3d5579097e7aa78a212dbd4324f35
