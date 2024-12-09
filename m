From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cunicu: 0.5.53 -> 0.5.65
Date: Mon, 09 Dec 2024 15:04:58 +0000
Message-ID: <363605.patch.d3ab8e2b11c4@nixpkgs.nixlore.dev>
In-Reply-To: <363605@nixpkgs.nixlore.dev>
References: <363605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363605/commits/d3ab8e2b11c4afdc687a509be1a96ec5fb59ea25
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cunicu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
index 073cabc3ead9..c95f16318391 100644
--- a/pkgs/by-name/cu/cunicu/package.nix
+++ b/pkgs/by-name/cu/cunicu/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule rec {
   pname = "cunicu";
-  version = "0.5.53";
+  version = "0.5.65";
 
   src = fetchFromGitHub {
     owner = "cunicu";
     repo = "cunicu";
     rev = "v${version}";
-    hash = "sha256-y8JyXf+LdquhVr9G5wX1LdMF7wpj5PZG3xXGAWoypzA=";
+    hash = "sha256-U+aFGh6OykjBUQvpm4TGE1AMfK0CAgjXjszC634x+/g=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ buildGoModule rec {
 
   CGO_ENABLED = 0;
 
-  vendorHash = "sha256-OiLVdEf6fcGHx0k0xC5sZwhnK0FiLgfdkz2zNgBbcgY=";
+  vendorHash = "sha256-g6qjtdxqwABjxm6kdqwtVgYHFqEvcU6PI4bCmebXt/U=";
 
   # These packages contain networking dependent tests which fail in the sandbox
   excludedPackages = [
