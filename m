From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] teams.libretro.members: remove MP2E
Date: Sun, 04 Feb 2024 20:46:25 +0000
Message-ID: <286363.patch.bd0d5d942428@nixpkgs.nixlore.dev>
In-Reply-To: <286363@nixpkgs.nixlore.dev>
References: <286363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286363/commits/bd0d5d942428115dd1bad480c4ea3ee0abd22b90
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because there is no activity in Nixpkgs registered since 2017.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0a44b520a4d1..7655f9ebc308 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -509,7 +509,6 @@ with lib.maintainers; {
     members = [
       aanderse
       edwtjo
-      MP2E
       thiagokokada
     ];
     scope = "Maintain Libretro, RetroArch and related packages.";
