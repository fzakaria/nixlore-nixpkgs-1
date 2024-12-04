From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.trytond: 7.2.9 -> 7.4.1
Date: Wed, 04 Dec 2024 16:27:28 +0000
Message-ID: <361806.patch.622043a25d41@nixpkgs.nixlore.dev>
In-Reply-To: <361806@nixpkgs.nixlore.dev>
References: <361806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361806/commits/622043a25d41a2101750e33623dfea82f6d096aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trytond/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trytond/default.nix b/pkgs/development/python-modules/trytond/default.nix
index c51766df6c90..fdcba87cef61 100644
--- a/pkgs/development/python-modules/trytond/default.nix
+++ b/pkgs/development/python-modules/trytond/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "trytond";
-  version = "7.2.9";
+  version = "7.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Bzt9m7oqjJXlGdaHaMfIEi1fkwRjkT9sT4+U1FCwaAE=";
+    hash = "sha256-yXDrwEijXW2UqyQhki7o6zZdIfa8dw5kSEkYhU/SCBI=";
   };
 
   build-system = [ setuptools ];
