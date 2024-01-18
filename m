From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipsec: 1.13.17 -> 1.13.18
Date: Thu, 18 Jan 2024 23:17:12 +0000
Message-ID: <281903.patch.9ba3d5621810@nixpkgs.nixlore.dev>
In-Reply-To: <281903@nixpkgs.nixlore.dev>
References: <281903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281903/commits/9ba3d562181034ad6a75b676f8af779fbc20275e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/chipsec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
index a012e336d343..e95b12e6d7e2 100644
--- a/pkgs/tools/security/chipsec/default.nix
+++ b/pkgs/tools/security/chipsec/default.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chipsec";
-  version = "1.13.17";
+  version = "1.13.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chipsec";
     repo = "chipsec";
     tag = version;
-    hash = "sha256-8QiFIk9bq/yX26jw9aOd6wtt+WDUwfLBUVD5hL30RKE=";
+    hash = "sha256-mBLXegL384q172yCJGe5cKMIcC1CXm1wFxMZhb6Ys2E=";
   };
 
   patches = [
