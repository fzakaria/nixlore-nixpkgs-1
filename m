From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svd2rust: 0.30.2 -> 0.30.3
Date: Sun, 19 Nov 2023 19:09:02 +0000
Message-ID: <268555.patch.3ccb93b31974@nixpkgs.nixlore.dev>
In-Reply-To: <268555@nixpkgs.nixlore.dev>
References: <268555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268555/commits/3ccb93b3197444af83e5eefdc42eff42ad230da9
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/svd2rust/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/svd2rust/default.nix b/pkgs/development/tools/rust/svd2rust/default.nix
index 999ae8b5ebab..ed08a3dd6ed9 100644
--- a/pkgs/development/tools/rust/svd2rust/default.nix
+++ b/pkgs/development/tools/rust/svd2rust/default.nix
@@ -2,14 +2,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "svd2rust";
-  version = "0.30.2";
+  version = "0.30.3";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-nZ9c4Rog7dvlsnu4y33Yp+PJzwvBKvwyxF4V5UeJCVE=";
+    hash = "sha256-bvRDCki7K5ycYfp0b6LKSrFgC/mbWQvzWKraOXzFoHI=";
   };
 
-  cargoHash = "sha256-wVv46yYlKsyxk+2eXwsd0jMC64Xk5+Krp18B2pKo0mo=";
+  cargoHash = "sha256-LQB1wctx3h7APbND63GkHT+IfWI9KyVfyVrdUJHcyMs=";
 
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
