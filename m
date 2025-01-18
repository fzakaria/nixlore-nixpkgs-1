From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alvr: 20.12.0 -> 20.12.1
Date: Sat, 18 Jan 2025 19:23:12 +0000
Message-ID: <374869.patch.7ba9030c138f@nixpkgs.nixlore.dev>
In-Reply-To: <374869@nixpkgs.nixlore.dev>
References: <374869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374869/commits/7ba9030c138f08f0a544a0f78fdfefeedae5e284
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/alvr-org/ALVR/releases/tag/v20.12.1
---
 pkgs/by-name/al/alvr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 759663e101cd..d24a3de05036 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -40,18 +40,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "alvr";
-  version = "20.12.0";
+  version = "20.12.1";
 
   src = fetchFromGitHub {
     owner = "alvr-org";
     repo = "ALVR";
     tag = "v${version}";
     fetchSubmodules = true; #TODO devendor openvr
-    hash = "sha256-4tilgZCUY5PehR0SQDOBahLaPVH4n5cgE7Ghw+SCgQk=";
+    hash = "sha256-T7KyGZwnJ9t4Bh8KFy190IV3igWCG+yn+OW9a6mgmYI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-ocwNVdozZeF0hYDhYMshSbRHKfBFawIcO7UbTwk10xc=";
+  cargoHash = "sha256-DE88nMC6qpbPJsBpdyITv6igMgwy4g40VCgFQQuRRTA=";
 
   patches = [
     (substituteAll {
