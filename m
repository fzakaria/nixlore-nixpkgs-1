From: "pthompson3" <34678+PhilT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pykeepass: fix No module found pkg_resources
Date: Sat, 20 Jul 2024 14:24:55 +0000
Message-ID: <328675.patch.7643fc8a10e2@nixpkgs.nixlore.dev>
In-Reply-To: <328675@nixpkgs.nixlore.dev>
References: <328675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328675/commits/7643fc8a10e22e2a41e7bddd6c5756cc8367deac
X-GitHub-Login: PhilT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykeepass/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index d21620696feb..417601c034dd 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
     construct
     lxml
     pycryptodomex
+    setuptools
   ];
 
   propagatedNativeBuildInputs = [ argon2-cffi ];
