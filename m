From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-23.11] nwjs: 0.84.0 -> 0.85.0"
Date: Mon, 27 May 2024 12:26:56 +0000
Message-ID: <315071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315071
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#304822 because 0.85.0 included breaking changes and thus breaks several packages. Referring to: https://github.com/NixOS/nixpkgs/pull/310809

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315071
base-commit: 70e5ed1d3185d9962646c86496eee88788ffb2f4
