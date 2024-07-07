From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib/default.nix: point to categories.nix
Date: Sun, 07 Jul 2024 21:30:21 +0000
Message-ID: <325357.patch.0be99db2e710@nixpkgs.nixlore.dev>
In-Reply-To: <325357@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357/commits/0be99db2e710be53b8bebe2725fe7ffe160e6d05
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a proof-of-concept for https://github.com/NixOS/rfcs/pull/146
---
 lib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/default.nix b/lib/default.nix
index ef0bb60ab8c5..bc564a881b41 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -25,6 +25,7 @@ let
     customisation = callLibs ./customisation.nix;
     derivations = callLibs ./derivations.nix;
     maintainers = import ../maintainers/maintainer-list.nix;
+    categories = callLibs ./categories.nix;
     teams = callLibs ../maintainers/team-list.nix;
     meta = callLibs ./meta.nix;
     versions = callLibs ./versions.nix;
