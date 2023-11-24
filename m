From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lexicon: 3.16.1 -> 3.17.0
Date: Fri, 24 Nov 2023 23:37:02 +0000
Message-ID: <269748.patch.0865dc9d9746@nixpkgs.nixlore.dev>
In-Reply-To: <269748@nixpkgs.nixlore.dev>
References: <269748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269748/commits/0865dc9d9746f7c8d16b006a36fcb772f86ecdbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dns-lexicon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dns-lexicon/default.nix b/pkgs/development/python-modules/dns-lexicon/default.nix
index d92fe015ea8c..7f805c5e81c4 100644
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
     tag = "v${version}";
-    hash = "sha256-79/zz0TOCpx26TEo6gi9JDBQeVW2azWnxAjWr/FGRLA=";
+    hash = "sha256-fTR3sXMdpcI6/Vch59XHff0h1SgnvQzYeKWHv3FUsXY=";
   };
 
   nativeBuildInputs = [ poetry-core ];
