From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: 0.101.0 -> 0.102.0
Date: Wed, 05 Feb 2025 14:15:04 +0000
Message-ID: <379625.patch.60a6319ffba1@nixpkgs.nixlore.dev>
In-Reply-To: <379625@nixpkgs.nixlore.dev>
References: <379625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379625/commits/60a6319ffba1ed317dc3845095fee760acd97fcf
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.nushell.sh/blog/2025-02-04-nushell_0_102_0.html
Diff: https://github.com/nushell/nushell/compare/0.101.0...0.102.0
---
 pkgs/shells/nushell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index dd453cd8bdd1..c0fcb5ecfcb0 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  version = "0.101.0";
+  version = "0.102.0";
 in
 
 rustPlatform.buildRustPackage {
@@ -33,10 +33,10 @@ rustPlatform.buildRustPackage {
     owner = "nushell";
     repo = "nushell";
     tag = version;
-    hash = "sha256-Ptctp2ECypmSd0BHa6l09/U7wEjtLsvRSQV/ISz9+3w=";
+    hash = "sha256-ISiixFQ2m++WKX66SnvF1VZpgYJjgchRWSlo/Cp/Ybs=";
   };
 
-  cargoHash = "sha256-KOIVlF8V5bdtGIFbboTQpVSieETegA6iF7Hi6/F+2bE=";
+  cargoHash = "sha256-pgOR4yPOTOeeYTcSwdnAJi3pu4mX9LW25bwO5Pb695Y=";
 
   nativeBuildInputs =
     [ pkg-config ]
