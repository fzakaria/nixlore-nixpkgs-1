From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.17.3 -> 0.18.0
Date: Sat, 12 Dec 2026 09:54:53 +0000
Message-ID: <601228.patch.0adda7e5e212@nixpkgs.nixlore.dev>
In-Reply-To: <601228@nixpkgs.nixlore.dev>
References: <601228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601228/commits/0adda7e5e21210889a64911fc1a47895ae93b490
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index e9f41ef81648..6b9fff3e6c08 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -40,7 +40,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotifast";
-  version = "0.17.3";
+  version = "0.18.0";
 
   __structuredAttrs = true;
 
@@ -48,10 +48,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vWzI8anVhhBqjB9/djYZ4B3u2aB9XIqgNPz3TIYvzVI=";
+    hash = "sha256-SdL9Xe222B58LsA04ublFmwsIb9i7ESUJhZL4xml0Es=";
   };
 
-  cargoHash = "sha256-gOJarFseeOUxhwEE+Y2wqwhjX0BVmDrF5/R8epPJ6uQ=";
+  cargoHash = "sha256-4Mc6jy9zk6S9ZMu6IoOr6O/kOqyc4gFGP6rD4EvHSMU=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
