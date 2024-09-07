From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vid-stab: unstable-2022-05-30 -> 1.1.1-unstable-2024-06-15
Date: Sat, 07 Sep 2024 12:34:39 +0000
Message-ID: <340300.patch.dbd0186906b7@nixpkgs.nixlore.dev>
In-Reply-To: <340300@nixpkgs.nixlore.dev>
References: <340300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340300/commits/dbd0186906b7e40470baca74e474d3da728ca263
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vid-stab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vid-stab/package.nix b/pkgs/by-name/vi/vid-stab/package.nix
index ee00a7b1d4f0..14efd75ea890 100644
--- a/pkgs/by-name/vi/vid-stab/package.nix
+++ b/pkgs/by-name/vi/vid-stab/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vid.stab";
-  version = "unstable-2022-05-30";
+  version = "1.1.1-unstable-2024-06-15";
 
   src = fetchFromGitHub {
     owner = "georgmartius";
     repo = pname;
-    rev = "90c76aca2cb06c3ff6f7476a7cd6851b39436656";
-    sha256 = "sha256-p1VRnkBeUpET3O2FmaJMyN5/EoSOQLdmRIVbzZcQaKY=";
+    rev = "8dff7ad3c10ac663745f2263037f6e42b993519c";
+    sha256 = "sha256-WqTNDGGAxP1pPZbZM6aU+2eJh+L0JqlOoySdx9ttoI8=";
   };
 
   nativeBuildInputs = [ cmake ];
