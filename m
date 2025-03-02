From: =?utf-8?q?Alper_=C3=87elik?= <alper@alper-celik.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geckodriver -> 0.35.0 -> 0.36.0
Date: Sun, 02 Mar 2025 11:45:24 +0000
Message-ID: <386361.patch.91e896bae06e@nixpkgs.nixlore.dev>
In-Reply-To: <386361@nixpkgs.nixlore.dev>
References: <386361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386361/commits/91e896bae06e77b27b6813fa4c1669d2daea82af
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/geckodriver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
index 4acd337e0f99..069e9ad24da8 100644
--- a/pkgs/development/tools/geckodriver/default.nix
+++ b/pkgs/development/tools/geckodriver/default.nix
@@ -8,18 +8,18 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  version = "0.35.0";
+  version = "0.36.0";
   pname = "geckodriver";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "geckodriver";
     tag = "v${version}";
-    sha256 = "sha256-3EJP+y+Egz0kj5e+1FRHPGWfneB/tCCVggmgmylMyDE=";
+    sha256 = "sha256-rqJ6+QKfEhdHGZBT9yEWtsBlETxz4XeEZXisXf7RdIE=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-BZosk8tCHpQqQTNFe8BPArdkTHoRN/SViG10xtYs8jY=";
+  cargoHash = "sha256-wFRZhQzFBwwNfiszwr7XK3e8tfqqFG6DIe7viWvB5vg=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
