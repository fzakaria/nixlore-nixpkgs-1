From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatus: 5.17.0 -> 5.18.1
Date: Sun, 08 Jun 2025 08:24:52 +0000
Message-ID: <414946.patch.cf35fe42a532@nixpkgs.nixlore.dev>
In-Reply-To: <414946@nixpkgs.nixlore.dev>
References: <414946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414946/commits/cf35fe42a5326eb5675817119488a6538f36d4f0
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatus/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ga/gatus/package.nix b/pkgs/by-name/ga/gatus/package.nix
index 050d1db2b80c..fcb510b21fac 100644
--- a/pkgs/by-name/ga/gatus/package.nix
+++ b/pkgs/by-name/ga/gatus/package.nix
@@ -4,19 +4,18 @@
   fetchFromGitHub,
   nixosTests,
 }:
-
 buildGoModule rec {
   pname = "gatus";
-  version = "5.17.0";
+  version = "5.18.1";
 
   src = fetchFromGitHub {
     owner = "TwiN";
     repo = "gatus";
     rev = "v${version}";
-    hash = "sha256-/YOC13ut1k48vx/LapcShNfi83LxbC62yxKuanlUI9k=";
+    hash = "sha256-pLl1rZhxsErZinbCFfXeDtj3gBSphPPznHq54XSR5M8=";
   };
 
-  vendorHash = "sha256-gr/GmZaaNwp/jQwnDiU/kfDWaciQloxP9vNlVTwMQjE=";
+  vendorHash = "sha256-5e4+U7nksU2Xkdw84M/GY+LvD5LrfCSKqzFHSQQUwY8=";
 
   subPackages = [ "." ];
 
