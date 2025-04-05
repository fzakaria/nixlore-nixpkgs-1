From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nickel: Pin nixVersions.nix_2_24
Date: Sat, 05 Apr 2025 22:41:26 +0000
Message-ID: <396442.patch.d6bd5f2f50a9@nixpkgs.nixlore.dev>
In-Reply-To: <396442@nixpkgs.nixlore.dev>
References: <396442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396442/commits/d6bd5f2f50a9ca25e310e67e6ce0fd929baf8a20
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 6be15bb7d196..4e929e4d6395 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -6,7 +6,7 @@
   python3,
   versionCheckHook,
   pkg-config,
-  nix,
+  nixVersions,
   nix-update-script,
   enableNixImport ? true,
 }:
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
 
   buildInputs = lib.optionals enableNixImport [
-    nix
+    nixVersions.nix_2_24
     boost
   ];
 
