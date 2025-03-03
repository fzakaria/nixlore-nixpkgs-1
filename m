From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] legcord: 1.0.8 -> 1.1.0
Date: Mon, 03 Mar 2025 09:18:26 +0000
Message-ID: <386652.patch.80c2b635e98c@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/80c2b635e98cb388f935f5a8e9a469c3f758a43a
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Legcord/Legcord/releases/tag/v1.1.0
(cherry picked from commit 2a8ba25a608291ead5568a8579d5f2a8b4cb4b04)
---
 pkgs/by-name/le/legcord/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index cdc8a6b1ce3e..b963e234b140 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "legcord";
-  version = "1.0.8";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Legcord";
     repo = "Legcord";
     rev = "v${version}";
-    hash = "sha256-VjEvW5vM6ByZUzQw21iH347M1KmED+zRrRiS2glyJ1w=";
+    hash = "sha256-IfRjblC3L6A7HgeEDeDrRxtIMvWQB3P7mpq5bhaHWqk=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = "sha256-cgoFvCCjfR9HP1mJZJ0n/GELATO2lm0tDexSQE8fJGw=";
+    hash = "sha256-LbHYY97HsNF9cBQzAfFw+A/tLf27y3he9Bbw9H3RKK4=";
   };
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
