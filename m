From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libtensorflow: add gm6k as maintainer
Date: Thu, 10 Oct 2024 21:29:40 +0000
Message-ID: <347807.patch.f298f5457c9c@nixpkgs.nixlore.dev>
In-Reply-To: <347807@nixpkgs.nixlore.dev>
References: <347807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347807/commits/f298f5457c9cd0478bd0a6c17b90766ded80924f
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
