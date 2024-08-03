From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dns-lexicon: 3.16.1 -> 3.17.0
Date: Sat, 03 Aug 2024 13:10:49 +0000
Message-ID: <331985.patch.c9d2f9ea12cf@nixpkgs.nixlore.dev>
In-Reply-To: <331985@nixpkgs.nixlore.dev>
References: <331985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331985/commits/c9d2f9ea12cfb6a3c1a1dd57aa8ac8a3f6882d17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dns-lexicon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dns-lexicon/default.nix b/pkgs/development/python-modules/dns-lexicon/default.nix
index 225a04ee5342..a06d367cdb65 100644
--- a/pkgs/development/python-modules/dns-lexicon/default.nix
+++ b/pkgs/development/python-modules/dns-lexicon/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "dns_lexicon";
-  version = "3.16.1";
+  version = "3.17.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "Analogj";
     repo = "lexicon";
     rev = "refs/tags/v${version}";
-    hash = "sha256-79/zz0TOCpx26TEo6gi9JDBQeVW2azWnxAjWr/FGRLA=";
+    hash = "sha256-fTR3sXMdpcI6/Vch59XHff0h1SgnvQzYeKWHv3FUsXY=";
   };
 
   nativeBuildInputs = [ poetry-core ];
