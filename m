From: "Artur Manuel" <amad@atl.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] nicotine-plus: 3.3.8 -> 3.3.10
Date: Thu, 13 Mar 2025 03:18:50 +0000
Message-ID: <389421.patch.9536d59054f3@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/9536d59054f32e960f932973836defec527e1c0b
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nicotine-plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
index f5ee675bd5d1..0c42fc06e5d6 100644
--- a/pkgs/by-name/ni/nicotine-plus/package.nix
+++ b/pkgs/by-name/ni/nicotine-plus/package.nix
@@ -13,7 +13,7 @@
 let
 
   pname = "nicotine-plus";
-  version = "3.3.8";
+  version = "3.3.10";
 in
 python3Packages.buildPythonApplication {
   inherit pname version;
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication {
     owner = "nicotine-plus";
     repo = "nicotine-plus";
     tag = version;
-    hash = "sha256-KgFxMcL/sT00fkXLgdfDMAMODi4N1j1Y/oEKbjGaRdY=";
+    hash = "sha256-ic/+Us56UewMjD8vgmxxCisoId96Qtaq8/Ll+CCFR3Y=";
   };
 
   nativeBuildInputs = [
