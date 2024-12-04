From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sqlmap: 1.8.11 -> 1.8.12.post1
Date: Wed, 04 Dec 2024 18:56:37 +0000
Message-ID: <361841.patch.fad18465aeb3@nixpkgs.nixlore.dev>
In-Reply-To: <361841@nixpkgs.nixlore.dev>
References: <361841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361841/commits/fad18465aeb3ecaa35cf1076e4190fba7ec29d10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmap/default.nix b/pkgs/development/python-modules/sqlmap/default.nix
index 987f04dbdc9a..1d6347654de0 100644
--- a/pkgs/development/python-modules/sqlmap/default.nix
+++ b/pkgs/development/python-modules/sqlmap/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "sqlmap";
-  version = "1.8.11";
+  version = "1.8.12.post1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-um1s5vqiaTRxTDIlyd4wbi/u239K5EtLFspc2QdPWOQ=";
+    hash = "sha256-Y5UH/bcUQrm/v48CSZIy16DHpNYDZba1nSKfOMe8LsA=";
   };
 
   postPatch = ''
