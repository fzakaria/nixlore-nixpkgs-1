From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dbus-fast: 2.33.0 -> 2.37.0
Date: Thu, 06 Mar 2025 10:22:57 +0000
Message-ID: <387555.patch.a25a9a2094df@nixpkgs.nixlore.dev>
In-Reply-To: <387555@nixpkgs.nixlore.dev>
References: <387555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387555/commits/a25a9a2094df22724e4fc4796c927649f51d9dca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/refs/tags/v2.33.0...v2.37.0

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/blob/v2.37.0/CHANGELOG.md
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 49d9a1d4c7e0..ed1f81b29385 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "2.33.0";
+  version = "2.37.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "dbus-fast";
     tag = "v${version}";
-    hash = "sha256-U6NAEhoEcphAuvaAA2en4Ka4yFHiKPINl5CvtxE7FaI=";
+    hash = "sha256-MOwGoWzOClmOe01pJAedaoj6FIhXNSp1EmHjvS53CuE=";
   };
 
   # The project can build both an optimized cython version and an unoptimized
