From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifyd: 0.3.5-unstable-2024-08-13 -> 0.3.5-unstable-2024-09-05
Date: Sat, 07 Sep 2024 21:51:14 +0000
Message-ID: <340387.patch.eaec79b5bd03@nixpkgs.nixlore.dev>
In-Reply-To: <340387@nixpkgs.nixlore.dev>
References: <340387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340387/commits/eaec79b5bd03ea5053901e0ffc402dd85da0cac2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifyd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index 0d2b6c185ca5..2a9bd5394eb0 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -24,16 +24,16 @@
 
 rustPackages.rustPlatform.buildRustPackage rec {
   pname = "spotifyd";
-  version = "0.3.5-unstable-2024-08-13";
+  version = "0.3.5-unstable-2024-09-05";
 
   src = fetchFromGitHub {
     owner = "Spotifyd";
     repo = "spotifyd";
-    rev = "e342328550779423382f35cd10a18b1c76b81f40";
-    hash = "sha256-eP783ZNdzePQuhQE8SWYHwqK8J4+fperDYXAHWM0hz8=";
+    rev = "e280d84124d854af3c2f9509ba496b1c2ba6a1ae";
+    hash = "sha256-RFfM/5DY7IG0E79zc8IuXpSNAIjloMWI3ZVbyLxh4O8=";
   };
 
-  cargoHash = "sha256-jmsfB96uWX4CzEsS2Grr2FCptMIebj2DSA5z6zG9AJg=";
+  cargoHash = "sha256-z3zcQD2v71FZg6nEvKfaMiQU/aRAPFNt69b9Rm+jpuY=";
 
   nativeBuildInputs = [ pkg-config ];
 
