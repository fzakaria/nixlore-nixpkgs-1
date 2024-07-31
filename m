From: "Erik" <asd@asd.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] added picom-ftlabs fork
Date: Wed, 31 Jul 2024 09:13:08 +0000
Message-ID: <331233.patch.ce309fdfa990@nixpkgs.nixlore.dev>
In-Reply-To: <331233@nixpkgs.nixlore.dev>
References: <331233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331233/commits/ce309fdfa9900adafef4e44c249421b04c17bce9
X-GitHub-Login: erik-sundin-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-ftlabs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/picom-ftlabs/package.nix b/pkgs/by-name/pi/picom-ftlabs/package.nix
index 2d3ad4dcb737..d12216ff3ed3 100644
--- a/pkgs/by-name/pi/picom-ftlabs/package.nix
+++ b/pkgs/by-name/pi/picom-ftlabs/package.nix
@@ -32,14 +32,14 @@
   withDebug ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  pname = "picom";
-  version = "11.2";
+  pname = "picom-ftlabs";
+  version = "df4c6a3"; # Example date for the version
 
   src = fetchFromGitHub {
     owner = "FT-labs";
     repo = "picom";
-    rev = "v${finalAttrs.version}";
-    hash = "";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-FmORxY7SLFnAmtQyC82sK36RoUBa94rJ7BsDXjXUCXk=";
     fetchSubmodules = true;
   };
 
