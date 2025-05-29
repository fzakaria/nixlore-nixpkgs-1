From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dazl: 8.2.1 -> 8.3.0
Date: Thu, 29 May 2025 04:04:20 +0000
Message-ID: <411959.patch.78246b6f2805@nixpkgs.nixlore.dev>
In-Reply-To: <411959@nixpkgs.nixlore.dev>
References: <411959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411959/commits/78246b6f2805ac666dd5490d9b7547f0a44b0f27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dazl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dazl/default.nix b/pkgs/development/python-modules/dazl/default.nix
index 9658de515077..ee74e5e21878 100644
--- a/pkgs/development/python-modules/dazl/default.nix
+++ b/pkgs/development/python-modules/dazl/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "dazl";
-  version = "8.2.1";
+  version = "8.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "digital-asset";
     repo = "dazl-client";
     tag = "v${version}";
-    hash = "sha256-JeAdg+OW3Zd275zIYDmfBaF7RWEb+sLQ7xFIl67L2R8=";
+    hash = "sha256-w0jWhOOjOVLKUcfY2zR8dgckp7r/Gko+p3cuO8IIrM4=";
   };
 
   pythonRelaxDeps = [
@@ -59,6 +59,6 @@ buildPythonPackage rec {
     description = "High-level Ledger API client for Daml ledgers";
     license = lib.licenses.asl20;
     homepage = "https://github.com/digital-asset/dazl-client";
-    changelog = "https://github.com/digital-asset/dazl-client/releases/tag/v${version}";
+    changelog = "https://github.com/digital-asset/dazl-client/releases/tag/${src.tag}";
   };
 }
