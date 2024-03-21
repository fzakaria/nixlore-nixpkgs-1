From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-23.11] python3Packages.pyinfra: 2.8 -> 2.9.2
Date: Thu, 21 Mar 2024 21:58:05 +0000
Message-ID: <297850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297850
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Fizzadar/pyinfra/blob/v2.9.2/CHANGELOG.md

(cherry picked from commit e22264f8f5dd4c0f5f8b6957bac87f810a9fb47f and eebd1d6c0bcfcd147c3508255e987febbaff7218)

## Description of changes

These landed into master as part of #294305 so it is rather difficult to use the standard backporting machinery. On the other hand, the version update of pyinfra solves some annoying bugs and deserves to be backported.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297850
base-commit: 8c2a8f922ff4eb12bc2d6d1486f247ee3f02279e
