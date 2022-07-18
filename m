From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package structure
Date: Mon, 18 Jul 2022 21:00:44 +0000
Message-ID: <295042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295042
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

It is hard for new package contributors to know where they should define their package, since the [pkgs](https://github.com/NixOS/nixpkgs/tree/master/pkgs) subdirectory is laid out fairly arbitrarily. And then there's the pseudo-sorted humongous [all-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix) that's become unmanageable at this point.

**Goal**

When new contributors easily know where they can define their package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295042
