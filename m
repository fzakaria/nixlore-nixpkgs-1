From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iniparser: 4.2.4 -> 4.2.5
Date: Sun, 12 Jan 2025 06:28:58 +0000
Message-ID: <373126.patch.7f42bd1e62d1@nixpkgs.nixlore.dev>
In-Reply-To: <373126@nixpkgs.nixlore.dev>
References: <373126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373126/commits/7f42bd1e62d10b7181a16e8bad4ddd9b35697116
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/iniparser/iniparser/-/releases/v4.2.5
---
 pkgs/by-name/in/iniparser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/iniparser/package.nix b/pkgs/by-name/in/iniparser/package.nix
index b0bb4dce192f..cc64d69a0fdb 100644
--- a/pkgs/by-name/in/iniparser/package.nix
+++ b/pkgs/by-name/in/iniparser/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iniparser";
-  version = "4.2.4";
+  version = "4.2.5";
 
   src = fetchFromGitLab {
     owner = "iniparser";
     repo = "iniparser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-R069LuOmjCFj7dHXiMjuK7WUupk5+dVd8IDKY/wBn2o=";
+    hash = "sha256-YyIuvkM58WilqggzFcG7BNWSG5t2vHMOUu78PKvdItQ=";
   };
 
   patches = lib.optionals finalAttrs.finalPackage.doCheck [
