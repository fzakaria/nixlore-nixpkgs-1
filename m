From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.boxx: remove unneeded dependency on fn
Date: Sat, 08 Feb 2025 17:01:04 +0000
Message-ID: <380403.patch.25c4d400a450@nixpkgs.nixlore.dev>
In-Reply-To: <380403@nixpkgs.nixlore.dev>
References: <380403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380403/commits/25c4d400a450ffd0035c3405f44d23c66d63a273
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boxx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/boxx/default.nix b/pkgs/development/python-modules/boxx/default.nix
index 1a0821f7d5fb..e0a49c0f6ba2 100644
--- a/pkgs/development/python-modules/boxx/default.nix
+++ b/pkgs/development/python-modules/boxx/default.nix
@@ -10,7 +10,6 @@
   pandas,
   imageio,
   snakeviz,
-  fn,
   pyopengl,
   seaborn,
   torch,
@@ -37,7 +36,6 @@ buildPythonPackage rec {
     pandas
     imageio
     snakeviz
-    fn
     pyopengl
     seaborn
   ];
