From: "Nick Ionata" <n.ionata129@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: 0.43.1 -> 0.44.0
Date: Tue, 14 Jan 2025 01:29:55 +0000
Message-ID: <373601.patch.4769d2bad5ad@nixpkgs.nixlore.dev>
In-Reply-To: <373601@nixpkgs.nixlore.dev>
References: <373601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373601/commits/4769d2bad5adb7099185b1974546ef9a45abaaf5
X-GitHub-Login: nionata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 89da20033788..05248b13949b 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -24,7 +24,7 @@
 
 let
   pname = "vector";
-  version = "0.43.1";
+  version = "0.44.0";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -33,11 +33,11 @@ rustPlatform.buildRustPackage {
     owner = "vectordotdev";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-BFVRaHNd9LMJQnkHHfNtvGKkv8q7GjnT+FzNwSc8GZw=";
+    hash = "sha256-dYjZRTJ0/jb/GsADMy7CkTpFrevSAZz5IMj1mLm22Es=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-1xxEu4/IxUe10Wngz1RUT6Iu982pueRteiOwg6BZ1/E=";
+  cargoHash = "sha256-easBpuypi9wCtfMaeMQg8EVlHhBBWUof3eDRkv0THPM=";
 
   nativeBuildInputs =
     [
