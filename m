From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.reflex-gi-gtk: Fix the build
Date: Sun, 03 Mar 2024 13:27:40 +0000
Message-ID: <293011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293011
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into the `haskell-updates` branch, PR #279413.

It jailbreaks reflex-gi-gtk and disables building of the example executable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293011
base-commit: b74f04cf79daa17529e9baaadff7377f4efa205c
