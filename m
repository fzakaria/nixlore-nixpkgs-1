From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlauncher: 3.4.34.2 -> 3.4.35.3
Date: Mon, 20 Nov 2023 03:12:50 +0000
Message-ID: <268625.patch.07ca66a0976a@nixpkgs.nixlore.dev>
In-Reply-To: <268625@nixpkgs.nixlore.dev>
References: <268625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268625/commits/07ca66a0976aec31462861c7eb281574b4c5fcba
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/atlauncher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
index d6e3dc05a802..423bb9fc2c0a 100644
--- a/pkgs/games/atlauncher/default.nix
+++ b/pkgs/games/atlauncher/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atlauncher";
-  version = "3.4.34.2";
+  version = "3.4.35.3";
 
   src = fetchurl {
     url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
-    hash = "sha256-l9OoHunK0xfY6xbNpjs9lfsVd3USM1GHgutTMMVq8S8=";
+    hash = "sha256-2080rVGBBM3YZmmBVBfMhnCErLzxuRDDi4zmCniJYFY=";
   };
 
   env.ICON = fetchurl {
