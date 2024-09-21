From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.furl: add link to upstream issue
Date: Sat, 21 Sep 2024 04:28:23 +0000
Message-ID: <343421.patch.8f280f4cb8ed@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421/commits/8f280f4cb8edc5f41305ca9221a8320eafff7f33
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/furl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
index 4431e2c86867..8fcaeb27d04a 100644
--- a/pkgs/development/python-modules/furl/default.nix
+++ b/pkgs/development/python-modules/furl/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # AssertionError: assert '//////path' == '////path'
+    # https://github.com/gruns/furl/issues/176
     "test_odd_urls"
   ];
 
