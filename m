From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] teams: add guile
Date: Fri, 04 Oct 2024 22:47:12 +0000
Message-ID: <346539.patch.ef6b75ff4fd5@nixpkgs.nixlore.dev>
In-Reply-To: <346539@nixpkgs.nixlore.dev>
References: <346539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346539/commits/ef6b75ff4fd5d8465e19c71b3fefde06a908acf9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9b6bcd5fb569..8dd6d66e94fe 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -442,6 +442,12 @@ with lib.maintainers;
     shortName = "GraalVM-CE";
   };
 
+  guile = {
+    members = [ ];
+    scope = "Maintain Guile interpreter and companion libraries.";
+    shortName = "Guile";
+  };
+
   haskell = {
     members = [
       cdepillabout
