From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etcd_3_5: 3.5.11 -> 3.5.12
Date: Tue, 06 Feb 2024 18:03:27 +0000
Message-ID: <286782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286782
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd_3_5: 3.5.11 -> 3.5.12

Release: https://github.com/etcd-io/etcd/releases/tag/v3.5.12

Changelog: https://github.com/etcd-io/etcd/blob/main/CHANGELOG/CHANGELOG-3.5.md

* etcd NixOS tests passes.
* I'm using `etcd 3.5.12` in both `aarch64-linux` and `x86_64-linux` in my environment. So far, I'm unaware of a problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/286782
base-commit: 7f90b56ea122222d295971aee3c95d9f48ee38fe
