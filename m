From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.luv: 0.5.12 -> 0.5.14
Date: Sat, 27 Apr 2024 16:30:03 +0000
Message-ID: <307255.patch.be7fe6a1f3bb@nixpkgs.nixlore.dev>
In-Reply-To: <307255@nixpkgs.nixlore.dev>
References: <307255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307255/commits/be7fe6a1f3bbe4bea14202b27826feaaca7cc9db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/luv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index 3f2d462fd15e..83c7d97a4382 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage rec {
   pname = "luv";
-  version = "0.5.12";
+  version = "0.5.14";
 
   minimalOCamlVersion = "4.03";
 
   src = fetchurl {
     url = "https://github.com/aantron/luv/releases/download/${version}/luv-${version}.tar.gz";
-    sha256 = "sha256-dp9qCIYqSdROIAQ+Jw73F3vMe7hnkDe8BgZWImNMVsA=";
+    sha256 = "sha256-jgG0pQyIds3ZjY4kXAaHxNxNiDrtFhrZxazh+x/arpk=";
   };
 
   postConfigure = ''
