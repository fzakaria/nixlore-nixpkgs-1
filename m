From: "Brad Wadsworth" <brad.wadsworth@mavenwave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kpt: updated version from 0.39.3 to 1.0.0-beta.49. Also updated owner repository.
Date: Thu, 21 Mar 2024 16:11:03 +0000
Message-ID: <297753.patch.6b55b9705b37@nixpkgs.nixlore.dev>
In-Reply-To: <297753@nixpkgs.nixlore.dev>
References: <297753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297753/commits/6b55b9705b37f25e4282285bd1aedfe5e5f0f018
X-GitHub-Login: bradkwadsworth-mw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kpt/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kpt/default.nix b/pkgs/applications/networking/cluster/kpt/default.nix
index 8ae2138907b1..cb11f49bd1db 100644
--- a/pkgs/applications/networking/cluster/kpt/default.nix
+++ b/pkgs/applications/networking/cluster/kpt/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "kpt";
-  version = "0.39.3";
+  version = "1.0.0-beta.49";
 
   src = fetchFromGitHub {
-    owner = "GoogleContainerTools";
+    owner = "kptdev";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-vidrKfmP0Lw6EYYufLDxh3ROOJ3hPIusDTI/Hr73NYM=";
+    hash = "sha256-whqA1ACN7vXSDWVi55/fJKnuBrDCIdOpyDS8KNrhZq0=";
   };
 
-  vendorHash = "sha256-CoXlUX9hkP8gijA/vg19AS9030w95A2oKGD1wjzO8ak=";
+  vendorHash = "sha256-NQ/JqXokNmr8GlIhqTJb0JFyU2mAEXO+2y5vI79TuX4=";
 
   subPackages = [ "." ];
 
@@ -23,6 +23,5 @@ buildGoModule rec {
     homepage = "https://googlecontainertools.github.io/kpt/";
     license = licenses.asl20;
     maintainers = with maintainers; [ mikefaille ];
-    broken = stdenv.isDarwin;
   };
 }
