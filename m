From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.qrcode: 8.1 -> 8.2
Date: Wed, 30 Apr 2025 18:53:53 +0000
Message-ID: <403126.patch.7b87de7d5c8e@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126/commits/7b87de7d5c8e70c8e1cc2d4dbf05a9bf9cd93da2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qrcode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
index 0bc37e644b86..c6f1d6163661 100644
--- a/pkgs/development/python-modules/qrcode/default.nix
+++ b/pkgs/development/python-modules/qrcode/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage rec {
   pname = "qrcode";
-  version = "8.1";
+  version = "8.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6N9zyvcsO6zj6T2foK9ap4Jn1PP1vHqxsgjycWBaXkg=";
+    hash = "sha256-NcPypBcrMxNqufaz7xwAJg3S9m+FjyTYhBigFfRGUGw=";
   };
 
   build-system = [ poetry-core ];
