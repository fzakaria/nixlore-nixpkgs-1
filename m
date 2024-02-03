From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python311Packages.markupsafe: 2.1.3 -> 2.1.5"
Date: Sat, 03 Feb 2024 14:41:40 +0000
Message-ID: <286070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286070
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#285928

Causes a darwin-stdenv rebuild, I missed that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/286070
base-commit: b6f197d2860b2f560adcc9ab87eeb89bb8bc7913
