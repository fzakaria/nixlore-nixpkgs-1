From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] duden: 0.18.0 -> 0.19.1
Date: Thu, 29 Feb 2024 00:41:50 +0000
Message-ID: <292193.patch.36da5a3900fb@nixpkgs.nixlore.dev>
In-Reply-To: <292193@nixpkgs.nixlore.dev>
References: <292193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292193/commits/36da5a3900fb792105b5b532c124661b23432134
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: linuxissuper <m+nix@linuxistcool.de>
Co-authored-by: R. RyanTM <ryantm-bot@ryantm.com>
---
 pkgs/development/python-modules/duden/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/duden/default.nix b/pkgs/development/python-modules/duden/default.nix
index a28ae2e1291a..6381da7271ee 100644
--- a/pkgs/development/python-modules/duden/default.nix
+++ b/pkgs/development/python-modules/duden/default.nix
@@ -13,14 +13,14 @@
 let
   finalAttrs = {
     pname = "duden";
-    version = "0.18.0";
+    version = "0.19.1";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "radomirbosak";
       repo = "duden";
       rev = finalAttrs.version;
-      hash = "sha256-ZrarN09Znw4m6YiZxD7q7dTJ49WjmHDobLnOt8JCwvc=";
+      hash = "sha256-c6IItrjFVbsdYg3sDrExcxv7aRcKhd/M5hiZD+wBZ2Y=";
     };
 
     nativeBuildInputs = [
@@ -49,7 +49,7 @@ let
       '';
       license = with lib.licenses; [ mit ];
       mainProgram = "duden";
-      maintainers = with lib.maintainers; [ AndersonTorres ];
+      maintainers = with lib.maintainers; [ AndersonTorres linuxissuper ];
     };
   };
 in
