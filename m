From: "willow" <52585984+Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exodus: 24.41.6 -> 25.9.2
Date: Mon, 10 Mar 2025 17:40:35 +0000
Message-ID: <388764.patch.5dbc718f907f@nixpkgs.nixlore.dev>
In-Reply-To: <388764@nixpkgs.nixlore.dev>
References: <388764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388764/commits/5dbc718f907fd98ef71c59764284fec35a4acb3d
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exodus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index c3f467367b2d..ce356f5d15a0 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -28,12 +28,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "exodus";
-  version = "24.41.6";
+  version = "25.9.2";
 
   src = requireFile {
     name = "exodus-linux-x64-${finalAttrs.version}.zip";
     url = "https://downloads.exodus.com/releases/exodus-linux-x64-${finalAttrs.version}.zip";
-    hash = "sha256-lUL9n3EZVe2J7uCHUSJgI2g75Sp1Y/nfBTde7VId6sA=";
+    hash = "sha256-QEspr/n4TnwpCx9lBY874+dlcMvhXiYKhyqel7ebuzg=";
   };
 
   nativeBuildInputs = [ unzip ];
