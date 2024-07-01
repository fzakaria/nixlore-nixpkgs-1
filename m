From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/graphics/fiji/default.nix
Date: Mon, 01 Jul 2024 19:18:10 +0000
Message-ID: <323874.patch.9a5f8e3cc965@nixpkgs.nixlore.dev>
In-Reply-To: <323874@nixpkgs.nixlore.dev>
References: <323874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323874/commits/9a5f8e3cc965c9d3f4a15d485cbf3d990ce1426c
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fiji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
index 412ecbdf1d04..3d8cf49711c8 100644
--- a/pkgs/applications/graphics/fiji/default.nix
+++ b/pkgs/applications/graphics/fiji/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "20240614-2117";
 
   src = fetchurl {
-    url = "https://downloads.imagej.net/${pname}/archive/${version}/${pname}-nojre.zip";
+    url = "https://downloads.imagej.net/fiji/archive/${version}/fiji-nojre.zip";
     sha256 = "sha256-OCNnN8CYniNEIfKRHRBoJ3Fo+u5AwXoPJAzUCc4P+f0=";
   };
 
