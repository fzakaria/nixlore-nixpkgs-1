From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eww: 0.6.0-unstable-2025-05-18 -> 0.6.0-unstable-2025-06-17
Date: Mon, 23 Jun 2025 09:59:48 +0000
Message-ID: <419209.patch.953d3ec4fbc8@nixpkgs.nixlore.dev>
In-Reply-To: <419209@nixpkgs.nixlore.dev>
References: <419209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419209/commits/953d3ec4fbc887b53bb97602bcc47ccf634e27fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ew/eww/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
index ae65cb38d0f2..fc18e9da5565 100644
--- a/pkgs/by-name/ew/eww/package.nix
+++ b/pkgs/by-name/ew/eww/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "eww";
-  version = "0.6.0-unstable-2025-05-18";
+  version = "0.6.0-unstable-2025-06-17";
 
   src = fetchFromGitHub {
     owner = "elkowar";
     repo = "eww";
-    rev = "98c220126d912b935987766f56650b55f3e226eb";
-    hash = "sha256-zi+5G05aakh8GBdfHL1qcNo/15VEm5mXtHGgKMAyp1U=";
+    rev = "0e409d4a52bd3d37d0aa0ad4e2d7f3b9a8adcdb7";
+    hash = "sha256-QGs9H+SBoMjvznTh3RZVjlwQPkcz6S6CbxC71cS49dk=";
   };
 
   useFetchCargoVendor = true;
