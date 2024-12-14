From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] compiledb: remove multun from maintainers following their request
Date: Sat, 14 Dec 2024 21:27:20 +0000
Message-ID: <365250.patch.100a5e4fe826@nixpkgs.nixlore.dev>
In-Reply-To: <365250@nixpkgs.nixlore.dev>
References: <365250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365250/commits/100a5e4fe8266323a4ec67211ef1e921692f65af
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compiledb/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/compiledb/package.nix b/pkgs/by-name/co/compiledb/package.nix
index e5317f48bd97..87d07c05852f 100644
--- a/pkgs/by-name/co/compiledb/package.nix
+++ b/pkgs/by-name/co/compiledb/package.nix
@@ -40,9 +40,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "compiledb";
     license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/nickdiego/compiledb";
-    maintainers = with lib.maintainers; [
-      sigmanificient
-      multun
-    ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
   };
 }
