From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 0.10.0 -> 0.20.1
Date: Sat, 15 Mar 2025 12:03:55 +0000
Message-ID: <390115.patch.54e6a0c82513@nixpkgs.nixlore.dev>
In-Reply-To: <390115@nixpkgs.nixlore.dev>
References: <390115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390115/commits/54e6a0c8251341ae55a28baab3f127f1e78331d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mago/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 691fa58d9964..cd3aede4acf8 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mago";
-  version = "0.10.0";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = version;
-    hash = "sha256-NYAlLJsKI+twrlryVumjsOnY3xvEeLTO/rAFTZtE+KU=";
+    hash = "sha256-Rx4i4kz5czUyo059Hzd3D4+vfeTDEHTo7L+GBrOr1Uk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-0AnJIrA15WC3LPiokwuX9w9riaaL5s2vqwhj4XRa6LM=";
+  cargoHash = "sha256-Ws5CjNwWFh3I1Lkiht/jmAz0q8EmTln3WltAly+Xb4I=";
 
   env = {
     # Get openssl-sys to use pkg-config
