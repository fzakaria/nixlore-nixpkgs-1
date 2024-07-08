From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] flashgbx: 3.37 -> 4.0.1
Date: Mon, 08 Jul 2024 12:45:31 +0000
Message-ID: <325536.patch.781535abdeba@nixpkgs.nixlore.dev>
In-Reply-To: <325536@nixpkgs.nixlore.dev>
References: <325536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325536/commits/781535abdeba25677f8d63059b3fe29ad0e71c5a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lesserkuma/FlashGBX/releases/tag/4.0.1
---
 pkgs/by-name/fl/flashgbx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
index c816f7d00528..ccbceacf0ed9 100644
--- a/pkgs/by-name/fl/flashgbx/package.nix
+++ b/pkgs/by-name/fl/flashgbx/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "flashgbx";
-  version = "3.37";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     repo = "FlashGBX";
     owner = "lesserkuma";
     rev = version;
-    hash = "sha256-3527QmSSpGotFHKTg0yb6MgHKSze+9BECQWqZM3qKsw=";
+    hash = "sha256-TDrt0dtMX+SHnIUWnWqIhiL4AKqfQdrdwrKRsoBDrpQ=";
   };
 
   desktopItems = [
