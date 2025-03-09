From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.libusb1: 3.2.0 -> 3.3.0
Date: Sun, 09 Mar 2025 17:15:45 +0000
Message-ID: <388474.patch.705d4396dc01@nixpkgs.nixlore.dev>
In-Reply-To: <388474@nixpkgs.nixlore.dev>
References: <388474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388474/commits/705d4396dc0191dad502b4f8c4ca4812f0bcf5ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libusb1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libusb1/default.nix b/pkgs/development/python-modules/libusb1/default.nix
index 18a9603b0625..4ba25b72bb9a 100644
--- a/pkgs/development/python-modules/libusb1/default.nix
+++ b/pkgs/development/python-modules/libusb1/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "libusb1";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vpelletier";
     repo = "python-libusb1";
     tag = version;
-    hash = "sha256-D2VMqrq1MQa6gp8vxDiLRAqTDyRGK3qVKo6YMmo5Zrg=";
+    hash = "sha256-RPuSpkEsACbDkaG+nRuWAckvH/RStJgQWbfgTPY4OvQ=";
   };
 
   patches = [
