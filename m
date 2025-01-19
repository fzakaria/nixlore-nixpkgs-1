From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemfd: 0.4.4 -> 0.4.6
Date: Sun, 19 Jan 2025 23:00:32 +0000
Message-ID: <375183.patch.aa07c2b9135e@nixpkgs.nixlore.dev>
In-Reply-To: <375183@nixpkgs.nixlore.dev>
References: <375183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375183/commits/aa07c2b9135ea32aaedf472feebb24e0f7b77c16
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemfd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemfd/package.nix b/pkgs/by-name/sy/systemfd/package.nix
index 6c4e59cca313..4751cf78b6b5 100644
--- a/pkgs/by-name/sy/systemfd/package.nix
+++ b/pkgs/by-name/sy/systemfd/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.4.4";
+  version = "0.4.6";
 
 in
 rustPlatform.buildRustPackage {
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage {
     repo = "systemfd";
     owner = "mitsuhiko";
     rev = version;
-    sha256 = "sha256-U+pBKuoMhyIOhLl1nzmxk5yFt9nOq/KZ6rx9JhalLmM=";
+    sha256 = "sha256-OUsQBHymoiLClRS45KE4zsyOh/Df8psP0t8aIkKNZsM=";
   };
 
-  cargoHash = "sha256-k8FgdNVjFYO/lflVzRQUwHvdy4+eCNTnTYImdfy1GaQ=";
+  cargoHash = "sha256-4lgl/oZwxRLO88VHaHlu5/gRR9iOCIkYzRYaw5xWKGg=";
 
   meta = {
     description = "Convenient helper for passing sockets into another process";
