From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.06.17.01 -> 25.06.24.02
Date: Thu, 26 Jun 2025 23:32:14 +0000
Message-ID: <420374.patch.40274f7b57c2@nixpkgs.nixlore.dev>
In-Reply-To: <420374@nixpkgs.nixlore.dev>
References: <420374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420374/commits/40274f7b57c2ed619daf4f5b64dfde96d65fdadf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 2df334577e59..de1036b85677 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.06.17.01";
-  buildId = "4899"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "dc90221a4528e92e147de5746a6657d87b1856fa";
+  version = "25.06.24.02";
+  buildId = "4914"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "cc34c867daadaa5ee5c53ed951bc1f64f4dc6565";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-s73gIjqxTloYr5gwL9fHPhBh+fq5d1RFp8PeLe6bI84=";
+    hash = "sha256-FypX89fdH+dr12iC/2CoM6BAvUS6bGcSp04IiJjZtc4=";
   };
 
   nativeBuildInputs = [
