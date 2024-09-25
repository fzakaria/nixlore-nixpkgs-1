From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_libertinus:_7.050_=E2=86=92_7.051?=
Date: Wed, 25 Sep 2024 04:22:22 +0000
Message-ID: <344345.patch.fae15776d913@nixpkgs.nixlore.dev>
In-Reply-To: <344345@nixpkgs.nixlore.dev>
References: <344345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344345/commits/fae15776d913c8c1ff74b43b6dd4caa1310d3f07
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/libertinus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/libertinus/default.nix b/pkgs/data/fonts/libertinus/default.nix
index 1913330ed4c2..a9bdb0a2654f 100644
--- a/pkgs/data/fonts/libertinus/default.nix
+++ b/pkgs/data/fonts/libertinus/default.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "libertinus";
-  version = "7.050";
+  version = "7.051";
 
   src = fetchurl {
     url = "https://github.com/alerque/libertinus/releases/download/v${version}/Libertinus-${version}.tar.zst";
-    hash = "sha256-y7VMTEgjdusXu2OXSUSJuqz/B1XThk+bXHcuLz1D1Ck=";
+    hash = "sha256-JQZ3ySnTd1owkTZDWUN5ryZKwu8oAQNaody+MLm+I6Y=";
   };
 
   nativeBuildInputs = [ zstd ];
