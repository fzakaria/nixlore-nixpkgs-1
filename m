From: "DoctorDalek1963" <dyson.dyson@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fahclient: 8.3.18 -> 8.4.9
Date: Tue, 08 Jul 2025 23:19:13 +0000
Message-ID: <423651.patch.14ea21d9bf67@nixpkgs.nixlore.dev>
In-Reply-To: <423651@nixpkgs.nixlore.dev>
References: <423651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423651/commits/14ea21d9bf674871d7e9eb70c24534ab17014f3a
X-GitHub-Login: DoctorDalek1963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/foldingathome/client.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
index 24de920d1ddc..4c2ffc4b6439 100644
--- a/pkgs/applications/science/misc/foldingathome/client.nix
+++ b/pkgs/applications/science/misc/foldingathome/client.nix
@@ -15,13 +15,13 @@
 }:
 let
   pname = "fah-client";
-  version = "8.3.18";
+  version = "8.4.9";
 
   cbangSrc = fetchFromGitHub {
     owner = "cauldrondevelopmentllc";
     repo = "cbang";
     rev = "bastet-v${version}";
-    sha256 = "sha256-BQNomjz6Bhod3FOC5iICwt1rPrZgIxGQ08yspSvAnJc=";
+    sha256 = "sha256-xApE5m8YyIFRJLQYeboWelWukuuIjHNZxPDyq0RzSL4=";
   };
 
   fah-client = stdenv.mkDerivation {
@@ -31,7 +31,7 @@ let
       owner = "FoldingAtHome";
       repo = "fah-client-bastet";
       rev = "v${version}";
-      sha256 = "sha256-lqpC1fAMFb8iX02daVre/pE0c7DkwswlFigJS3ZGEjM=";
+      sha256 = "sha256-PewXhmkTru2yJhMkenbn7pcmVsa7eomjrMvs1PUGph8=";
     };
 
     nativeBuildInputs = [
