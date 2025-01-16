From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bash-language-server: 5.4.3 -> 5.6.0
Date: Thu, 16 Jan 2025 23:57:31 +0000
Message-ID: <374405.patch.ad51f37cbae9@nixpkgs.nixlore.dev>
In-Reply-To: <374405@nixpkgs.nixlore.dev>
References: <374405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374405/commits/ad51f37cbae97f94fc33ecd406be6ff83e3eda1a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bash-lsp/bash-language-server/compare/server-5.4.3...server-5.6.0
---
 pkgs/by-name/ba/bash-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index 3a0414e777f2..24daa4d25d10 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bash-language-server";
-  version = "5.4.3";
+  version = "5.6.0";
 
   src = fetchFromGitHub {
     owner = "bash-lsp";
     repo = "bash-language-server";
     rev = "server-${finalAttrs.version}";
-    hash = "sha256-F+GQmI8DviMYfx66VMqpF6UqYauWQdjuJZi8UR9KTdE=";
+    hash = "sha256-Pe32lQSlyWcyUbqwhfoulwNwhrnWdRcKFIl3Jj0Skac=";
   };
 
   pnpmWorkspaces = [ "bash-language-server" ];
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    hash = "sha256-lRfVM20c2OMbPk/dUiuEv07Fu6UujM42xJ5Uc9SpQa4=";
+    hash = "sha256-HB93H8KyVC9gdu2Cj3e95KPawsijrOH3a9A+ymYVx48=";
   };
 
   nativeBuildInputs = [
