From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lla: 0.3.7 -> 0.3.8
Date: Thu, 02 Jan 2025 17:37:15 +0000
Message-ID: <370312.patch.449cd0755bec@nixpkgs.nixlore.dev>
In-Reply-To: <370312@nixpkgs.nixlore.dev>
References: <370312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370312/commits/449cd0755bec4d1f40b56a4b4e50c6f07d887303
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lla/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/lla/package.nix b/pkgs/by-name/ll/lla/package.nix
index 5112d1aa4609..42f065b9ce71 100644
--- a/pkgs/by-name/ll/lla/package.nix
+++ b/pkgs/by-name/ll/lla/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "0.3.7";
+  version = "0.3.8";
 in
 rustPlatform.buildRustPackage {
   pname = "lla";
@@ -17,12 +17,12 @@ rustPlatform.buildRustPackage {
     owner = "triyanox";
     repo = "lla";
     tag = "v${version}";
-    hash = "sha256-8BnYLC5SGFvk9srRyLxflDgfVbbGMSHXBOjXQLMLIi8=";
+    hash = "sha256-KYhtnmjSIqwhZWNOdto+UbyaU4+SlCRx0o8tSxIkfr0=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  cargoHash = "sha256-H/BnJiR9+wcddAEWkKaqamTEDgjTUOMq1AiGWQAfjDM=";
+  cargoHash = "sha256-doEc6W3FkKbD0tiz4IHPBLtHEQAEU7IQgGHyDJJpIY4=";
 
   cargoBuildFlags = [ "--workspace" ];
 
