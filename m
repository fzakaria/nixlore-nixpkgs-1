From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.duppy: 0.9.4 -> 0.9.5
Date: Sun, 09 Mar 2025 05:50:45 +0000
Message-ID: <388375.patch.d687ef9f68c5@nixpkgs.nixlore.dev>
In-Reply-To: <388375@nixpkgs.nixlore.dev>
References: <388375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388375/commits/d687ef9f68c5bb71e55d86cabd6b30e283402403
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/duppy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/duppy/default.nix b/pkgs/development/ocaml-modules/duppy/default.nix
index 8a8188fa6730..5164c9455645 100644
--- a/pkgs/development/ocaml-modules/duppy/default.nix
+++ b/pkgs/development/ocaml-modules/duppy/default.nix
@@ -7,7 +7,7 @@
 
 buildDunePackage rec {
   pname = "duppy";
-  version = "0.9.4";
+  version = "0.9.5";
 
   minimalOCamlVersion = "4.07";
 
@@ -15,7 +15,7 @@ buildDunePackage rec {
     owner = "savonet";
     repo = "ocaml-duppy";
     rev = "v${version}";
-    sha256 = "sha256-rVdfAMu26YgS/TZk2XPqaR6KTDLbh9Elkf8rjhSnNO4=";
+    sha256 = "sha256-hWR7utYMxMjz8Cw0j6cgoHlUj4Jc7Q4vJHD5kGHN4Rc=";
   };
 
   propagatedBuildInputs = [ re ];
