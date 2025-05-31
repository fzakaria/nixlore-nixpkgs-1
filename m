From: "JS (normalc/ea)" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_libnick:_2025.3.3_=E2=86=92_2025.5.3?=
Date: Sat, 31 May 2025 07:19:42 +0000
Message-ID: <412582.patch.90d4bc4538cf@nixpkgs.nixlore.dev>
In-Reply-To: <412582@nixpkgs.nixlore.dev>
References: <412582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412582/commits/90d4bc4538cf855dbc22c795de92baea076cb8d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3db0216cb94d2cdc0ff9043e05552fcf237e9f0)
---
 pkgs/by-name/li/libnick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
index 4a5bb2ec33ca..cd28002b1158 100644
--- a/pkgs/by-name/li/libnick/package.nix
+++ b/pkgs/by-name/li/libnick/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnick";
-  version = "2025.3.3";
+  version = "2025.5.3";
 
   src = fetchFromGitHub {
     owner = "NickvisionApps";
     repo = "libnick";
     tag = finalAttrs.version;
-    hash = "sha256-5GO39rtSvg96y6VE0Ej4x7j1zDatP6JSktIcyhSrb98=";
+    hash = "sha256-JibExEI5MisKZ9kEIOMzDg8A8LEM8U+ckGFfnZu+ghQ=";
   };
 
   nativeBuildInputs =
