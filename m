From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vintagestory: remove unused `buildInputs`
Date: Tue, 01 Jul 2025 09:08:14 +0000
Message-ID: <421434.patch.1c000f80ac8e@nixpkgs.nixlore.dev>
In-Reply-To: <421434@nixpkgs.nixlore.dev>
References: <421434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421434/commits/1c000f80ac8ec320b0228b26a132f21f8a5c8967
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63cc2e2a3638c907e14418eb536c8a4d51caec0c)
---
 pkgs/by-name/vi/vintagestory/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 833c0d51e67c..928734a145f9 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -33,8 +33,6 @@ stdenv.mkDerivation rec {
     copyDesktopItems
   ];
 
-  buildInputs = [ dotnet-runtime_7 ];
-
   runtimeLibs = lib.makeLibraryPath (
     [
       gtk2
