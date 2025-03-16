From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isisdl: 1.3.20 -> 1.3.21
Date: Sun, 16 Mar 2025 15:47:37 +0000
Message-ID: <390416.patch.bccfeae00cf6@nixpkgs.nixlore.dev>
In-Reply-To: <390416@nixpkgs.nixlore.dev>
References: <390416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390416/commits/bccfeae00cf6e8b2564b8b417ca0886411690497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isisdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
index fc5286e99cad..be97db57636b 100644
--- a/pkgs/by-name/is/isisdl/package.nix
+++ b/pkgs/by-name/is/isisdl/package.nix
@@ -6,11 +6,11 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "isisdl";
-  version = "1.3.20";
+  version = "1.3.21";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-s0vGCJVSa6hf6/sIhzmaxpziP4izoRwcZfxvm//5inY=";
+    hash = "sha256-YyR0A7NqmUcR+hQnQlIgBdU6CxfHtDOjR3q5I21ROCI=";
   };
 
   pyproject = true;
