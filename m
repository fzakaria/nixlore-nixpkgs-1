From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] teams: create a team for Swift language
Date: Wed, 17 Jul 2024 16:16:37 +0000
Message-ID: <327960.patch.bbc25fdf9368@nixpkgs.nixlore.dev>
In-Reply-To: <327960@nixpkgs.nixlore.dev>
References: <327960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327960/commits/bbc25fdf936845051cad9dc9a3ef418011d76e91
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index bc154625997e..a645038be7b1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -951,6 +951,12 @@ with lib.maintainers;
     shortName = "StridTech";
   };
 
+  swift = {
+    members = [ ];
+    scope = "Maintain Swift compiler suite for NixOS.";
+    shortName = "Swift";
+  };
+
   systemd = {
     members = [ ];
     githubTeams = [ "systemd" ];
