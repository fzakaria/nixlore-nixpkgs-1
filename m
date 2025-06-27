From: "norude" <fedor.tryfanau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] atlauncher: 3.4.38.2 -> 3.4.40.1
Date: Fri, 27 Jun 2025 17:25:22 +0000
Message-ID: <420584.patch.ac9a5ab9c661@nixpkgs.nixlore.dev>
In-Reply-To: <420584@nixpkgs.nixlore.dev>
References: <420584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420584/commits/ac9a5ab9c661eefe8ac94757aeaab67a30f9d63f
X-GitHub-Login: norude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 52c7ed3caead..b8976d23f1c4 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -22,11 +22,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "atlauncher";
-  version = "3.4.38.2";
+  version = "3.4.40.1";
 
   src = fetchurl {
     url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
-    hash = "sha256-IKaHQwyT8DcLgwbanazkqIMUVGTsy4lqCwr5bvfHWGQ=";
+    hash = "sha256-AvToGfn0u8yJ4/rxRPGmowH7WZtufscQD1shqPOylSo=";
   };
 
   env.ICON = fetchurl {
