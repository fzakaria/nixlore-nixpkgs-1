From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libtensorflow: add gm6k as maintainer
Date: Thu, 31 Oct 2024 18:39:59 +0000
Message-ID: <352687.patch.f298f5457c9c@nixpkgs.nixlore.dev>
In-Reply-To: <352687@nixpkgs.nixlore.dev>
References: <352687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352687/commits/f298f5457c9cd0478bd0a6c17b90766ded80924f
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 9fdcb89eaa0c..43bbc5a39d1f 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -1115,7 +1115,10 @@ let
         description = "Computation using data flow graphs for scalable machine learning";
         homepage = "http://tensorflow.org";
         license = lib.licenses.asl20;
-        maintainers = with lib.maintainers; [ abbradar ];
+        maintainers = with lib.maintainers; [
+          abbradar
+          gm6k
+        ];
         platforms = with lib.platforms; linux ++ darwin;
         broken =
           !(xlaSupport -> cudaSupport)
