From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] schemaspy: add anthonyroussel to maintainers
Date: Sat, 24 Aug 2024 14:25:02 +0000
Message-ID: <337020.patch.54eab3591479@nixpkgs.nixlore.dev>
In-Reply-To: <337020@nixpkgs.nixlore.dev>
References: <337020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337020/commits/54eab3591479cafb28f17bf9abe99ce964578b0c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/schemaspy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/schemaspy/default.nix b/pkgs/development/tools/database/schemaspy/default.nix
index 35bf84f28613..4ec90ebe8e46 100644
--- a/pkgs/development/tools/database/schemaspy/default.nix
+++ b/pkgs/development/tools/database/schemaspy/default.nix
@@ -44,6 +44,6 @@ maven.buildMavenPackage rec {
     description = "Document your database simply and easily";
     mainProgram = "schemaspy";
     license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ jraygauthier ];
+    maintainers = with maintainers; [ jraygauthier anthonyroussel ];
   };
 }
