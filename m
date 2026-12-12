From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrode-scanner: 0.6.0 -> 0.6.2
Date: Sat, 12 Dec 2026 15:14:22 +0000
Message-ID: <601394.patch.668657b516c0@nixpkgs.nixlore.dev>
In-Reply-To: <601394@nixpkgs.nixlore.dev>
References: <601394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601394/commits/668657b516c0ffd7f75bff2f8ebf75a75728829f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrode-scanner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/corrode-scanner/package.nix b/pkgs/by-name/co/corrode-scanner/package.nix
index c628e62b582f..350dfd269335 100644
--- a/pkgs/by-name/co/corrode-scanner/package.nix
+++ b/pkgs/by-name/co/corrode-scanner/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "corrode-scanner";
-  version = "0.6.0";
+  version = "0.6.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ul0gic";
     repo = "corrode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f0EQ2m8yJEAUN7GFsdalVSwTDUfrOvLtX5HebHz7+Pg=";
+    hash = "sha256-IexP7jKUOeJ07eTOQ02x/sAB+ZStwHeWUpuTwjgZuAA=";
   };
 
-  cargoHash = "sha256-1NGrkhYaq4OD8gW0KltCLQjOkgACqkwXCnV68LZzwxM=";
+  cargoHash = "sha256-o/uV1K93bUrH0oCaIBJkWfsZcFdeBO7E+s7djH0SQKE=";
 
   nativeBuildInputs = [ pkg-config ];
 
