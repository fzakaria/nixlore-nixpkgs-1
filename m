From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mercurial: fix cargoDeps hash
Date: Sun, 23 Jun 2024 12:59:09 +0000
Message-ID: <321957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321957
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mercurial: fix cargoDeps hash

![image](https://github.com/NixOS/nixpkgs/assets/5861043/98127f75-6eae-475d-a8c8-5354cc12a566)

Found this problem at [libimobiledevice build](https://github.com/NixOS/nixpkgs/pull/321723#issuecomment-2184693488).

I don't know yet why cargoDeps hash changed. But this fixes builds for other packages.

Current best guess:

* https://github.com/NixOS/nixpkgs/pull/321960#issuecomment-2185099697

---
GitHub: https://github.com/NixOS/nixpkgs/pull/321957
base-commit: a7694217f3bfe86f51ce03fea042b1e66b2b1efd
