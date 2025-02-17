From: "Korrat" <korrat@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettypst: unstable-2024-10-20 -> 2.0.0
Date: Mon, 17 Feb 2025 19:00:01 +0000
Message-ID: <382895.patch.530356848507@nixpkgs.nixlore.dev>
In-Reply-To: <382895@nixpkgs.nixlore.dev>
References: <382895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382895/commits/53035684850779c37996434738694ad28ffb8adc
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettypst/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prettypst/package.nix b/pkgs/by-name/pr/prettypst/package.nix
index c71a5eac7f4b..cc821c9f4834 100644
--- a/pkgs/by-name/pr/prettypst/package.nix
+++ b/pkgs/by-name/pr/prettypst/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "prettypst";
-  version = "unstable-2024-10-20";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "antonWetzel";
     repo = "prettypst";
-    rev = "a724b56de0527faf0f1f1eecb17d0b847872411c";
-    hash = "sha256-CVvcrytEG2q6kPiGBMfy/oQCD63Gm2AenvLUhCUx6fw=";
+    rev = "2.0.0";
+    hash = "sha256-fGm3HDMJ12HlVOjLtaS2hcAzVl/jl4nqMYly0aBVRxw=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-NxCc5DGbeHJ3M2V4h/u0lvzEkSbFU+rMcSnu+kJ0rXM=";
+  cargoHash = "sha256-zfx6SDtvn5waKWZB1gVxcvCzP+Rp7+J+txaRHoRfaBM=";
 
   meta = {
     changelog = "https://github.com/antonWetzel/prettypst/blob/${src.rev}/changelog.md";
