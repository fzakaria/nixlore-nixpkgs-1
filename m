From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libtensorflow: add gm6k as maintainer
Date: Thu, 04 Jan 2024 02:21:56 +0000
Message-ID: <278616.patch.850af2a8a6a6@nixpkgs.nixlore.dev>
In-Reply-To: <278616@nixpkgs.nixlore.dev>
References: <278616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278616/commits/850af2a8a6a628cd7412a921aecfe824fcbf2e9c
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index e15e348d4632..b0a1974be5cc 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -1106,7 +1106,7 @@ let
         description = "Computation using data flow graphs for scalable machine learning";
         homepage = "http://tensorflow.org";
         license = lib.licenses.asl20;
-        maintainers = [ ];
+        maintainers = with lib.maintainers; [ gm6k ];
         platforms = with lib.platforms; linux ++ darwin;
         broken =
           !(xlaSupport -> cudaSupport)
