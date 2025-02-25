From: "Artur Manuel" <amad@atl.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nicotine-plus: 3.3.7 -> 3.3.8
Date: Tue, 25 Feb 2025 10:59:42 +0000
Message-ID: <384984.patch.c86a0f763c69@nixpkgs.nixlore.dev>
In-Reply-To: <384984@nixpkgs.nixlore.dev>
References: <384984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384984/commits/c86a0f763c699a3505958532cd662814a53209ec
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nicotine-plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
index f5005b8a5d04..0ba4bf98eeaf 100644
--- a/pkgs/by-name/ni/nicotine-plus/package.nix
+++ b/pkgs/by-name/ni/nicotine-plus/package.nix
@@ -12,13 +12,13 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "nicotine-plus";
-  version = "3.3.7";
+  version = "3.3.8";
   pyproject = true;
   src = fetchFromGitHub {
     owner = "nicotine-plus";
     repo = "nicotine-plus";
     tag = version;
-    hash = "sha256-Rj+dDkBXNV4l4A9LxjBApzBQ4c1edP5XjoPfpifkDoM=";
+    hash = "sha256-KgFxMcL/sT00fkXLgdfDMAMODi4N1j1Y/oEKbjGaRdY=";
   };
 
   nativeBuildInputs = [
