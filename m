From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libtensorflow: add gm6k as maintainer
Date: Tue, 09 Jan 2024 04:57:27 +0000
Message-ID: <279737.patch.a0a16f42fd9b@nixpkgs.nixlore.dev>
In-Reply-To: <279737@nixpkgs.nixlore.dev>
References: <279737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279737/commits/a0a16f42fd9bfc8624639d80490ebbad5ae5ea5b
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index fbc32dce05f3..d7d7421ff9a3 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -490,7 +490,7 @@ let
       description = "Computation using data flow graphs for scalable machine learning";
       homepage = "http://tensorflow.org";
       license = licenses.asl20;
-      maintainers = with maintainers; [ abbradar ];
+      maintainers = with maintainers; [ abbradar gm6k ];
       platforms = with platforms; linux ++ darwin;
       broken =
         #stdenv.isDarwin
