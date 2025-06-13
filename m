From: "Antonio Escalera" <207777671+aescalera-defenseunicorns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zarf: 0.55.6 -> 0.56.0
Date: Fri, 13 Jun 2025 15:10:10 +0000
Message-ID: <416477.patch.2ac1a49375b2@nixpkgs.nixlore.dev>
In-Reply-To: <416477@nixpkgs.nixlore.dev>
References: <416477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416477/commits/2ac1a49375b277f0273cdf4825eb2fc999113909
X-GitHub-Login: aescalera-defenseunicorns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index e000d9ae9eef..eb18ff5d88b3 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -5,10 +5,9 @@
   installShellFiles,
   stdenv,
 }:
-
 buildGoModule rec {
   pname = "zarf";
-  version = "0.55.6";
+  version = "0.56.0";
 
   src = fetchFromGitHub {
     owner = "zarf-dev";
@@ -20,7 +19,7 @@ buildGoModule rec {
   vendorHash = "sha256-AJd/QVL+ZoLORqeYrC/WkRtggYd3nhg8AEZ9Gb1j2tQ=";
   proxyVendor = true;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [installShellFiles];
 
   preBuild = ''
     mkdir -p build/ui
@@ -58,6 +57,7 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       ragingpastry
+      aescalera-defenseunicorns
     ];
   };
 }
