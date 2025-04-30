From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.qrcode: 8.0 -> 8.1
Date: Wed, 30 Apr 2025 18:53:52 +0000
Message-ID: <403126.patch.89f09af387c0@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126/commits/89f09af387c04cb6b077440cdac085160ebeba43
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qrcode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
index 5099900a29a1..0bc37e644b86 100644
--- a/pkgs/development/python-modules/qrcode/default.nix
+++ b/pkgs/development/python-modules/qrcode/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage rec {
   pname = "qrcode";
-  version = "8.0";
+  version = "8.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AlzisVD3/kKW0Rbum61FWmZDq09ufc5UFhOkdYy840c=";
+    hash = "sha256-6N9zyvcsO6zj6T2foK9ap4Jn1PP1vHqxsgjycWBaXkg=";
   };
 
   build-system = [ poetry-core ];
