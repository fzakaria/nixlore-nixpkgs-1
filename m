From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] cosmic-comp: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:25 +0000
Message-ID: <599787.patch.d1a60bafb7ff@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/d1a60bafb7ff6be1c8a76a36726fef7d433ab18e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112025.dNma3gcd8YmbFz9DLwcdX9bYBi5ygwBpqKG7CwaIL5k@z>

Diff: https://github.com/pop-os/cosmic-comp/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 317601649a3d4d5618ac3d370e9b4489f3b21846)
---
 pkgs/by-name/co/cosmic-comp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index cfde85193b26..3d532cb9a0cd 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -23,17 +23,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-comp";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-comp";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-1uQuMd/SUuO7oURiTmQeH8Sxe4rcBxr1surCIZXDjyw=";
+    hash = "sha256-nQkA1iPz4/qKVTDKYSRKy8l5bq56NNFmhiiNkfhuURc=";
   };
 
-  cargoHash = "sha256-cN0S7UvJQwUDOfF0xcBML0N0q8pWcG/0cOL7JwnlBbQ=";
+  cargoHash = "sha256-8wGdRDw9lkWZfUoDJlkAYkn3YO03Hpvt7QiONuzFggM=";
 
   # Only default feature is systemd
   buildNoDefaultFeatures = !useSystemd;
