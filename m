From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gam: 6.58 -> 20221101.195551
Date: Fri, 15 Mar 2024 08:00:57 +0000
Message-ID: <296097.patch.9765186dbf30@nixpkgs.nixlore.dev>
In-Reply-To: <296097@nixpkgs.nixlore.dev>
References: <296097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296097/commits/9765186dbf309cd727891f6910286307eda99576
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/gam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
index 5847bcf00d51..2a15a33b3737 100644
--- a/pkgs/tools/admin/gam/default.nix
+++ b/pkgs/tools/admin/gam/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gam";
-  version = "6.58";
+  version = "20221101.195551";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "GAM-team";
     repo = "GAM";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-AIaPzYavbBlJyi9arZN8HTmUXM7Tef0SIfE07PmV9Oo=";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-aSFbwjLqSRAxbOWPW3FUCGYbGrF1zxUbug6uBCcXUn4=";
   };
 
   sourceRoot = "${src.name}/src";
