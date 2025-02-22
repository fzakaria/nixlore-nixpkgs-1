From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocis: 5.0.9 -> 7.0.1
Date: Sat, 22 Feb 2025 20:57:01 +0000
Message-ID: <384343.patch.67787d822d1b@nixpkgs.nixlore.dev>
In-Reply-To: <384343@nixpkgs.nixlore.dev>
References: <384343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384343/commits/67787d822d1b0097e6bd48d39e975b72a98753d7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
index 41669e7cf9f8..6836860a5784 100644
--- a/pkgs/by-name/oc/ocis/package.nix
+++ b/pkgs/by-name/oc/ocis/package.nix
@@ -30,7 +30,7 @@ let
 in
 buildGoModule rec {
   pname = "ocis";
-  version = "5.0.9";
+  version = "7.0.1";
 
   vendorHash = null;
 
@@ -38,7 +38,7 @@ buildGoModule rec {
     owner = "owncloud";
     repo = "ocis";
     tag = "v${version}";
-    hash = "sha256-TsMrQx+P1F2t66e0tGG0VvRi4W7+pCpDHd0aNsacOsI=";
+    hash = "sha256-rCRqMIv0MQMlZyrUzscX6MJ9RyzLGRUzXxDr1ThBqLI=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ buildGoModule rec {
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
     sourceRoot = "${src.name}/services/idp";
-    hash = "sha256-gNlN+u/bobnTsXrsOmkDcWs67D/trH3inT5AVQs3Brs=";
+    hash = "sha256-qsZik6Wr6A0UAy2iWEtChlVmXGaSGgNYtTp0xgU3SE4=";
   };
   pnpmRoot = "services/idp";
 
