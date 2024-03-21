From: "Joshua Campbell" <me@joshuadcampbell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nix-update-script: add homepage
Date: Thu, 21 Mar 2024 15:30:41 +0000
Message-ID: <297745.patch.8083f47bc7fb@nixpkgs.nixlore.dev>
In-Reply-To: <297745@nixpkgs.nixlore.dev>
References: <297745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297745/commits/8083f47bc7fb30e1ca1d59e2c9a1b0b5e1395783
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-update-source/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix-update-source/default.nix b/pkgs/tools/package-management/nix-update-source/default.nix
index 533f487e3974..13b158db81e0 100644
--- a/pkgs/tools/package-management/nix-update-source/default.nix
+++ b/pkgs/tools/package-management/nix-update-source/default.nix
@@ -51,6 +51,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   meta = {
+    homepage = "https://github.com/timbertson/nix-update-source";
     description = "Utility to automate updating of nix derivation sources";
     maintainers = with lib.maintainers; [ timbertson ];
     license = lib.licenses.mit;
