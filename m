From: "Hariom Narang" <hariom.2711@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pylti: removed cov-core dependency
Date: Tue, 14 Nov 2023 17:50:10 +0000
Message-ID: <267495.patch.3b8886faa409@nixpkgs.nixlore.dev>
In-Reply-To: <267495@nixpkgs.nixlore.dev>
References: <267495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267495/commits/3b8886faa409244f4c1f17315557cb8fdc4c32b5
X-GitHub-Login: narang99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylti/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylti/default.nix b/pkgs/development/python-modules/pylti/default.nix
index e4368ec1ac3c..023347c6ad7b 100644
--- a/pkgs/development/python-modules/pylti/default.nix
+++ b/pkgs/development/python-modules/pylti/default.nix
@@ -12,7 +12,6 @@
 , pytest
 , pytestcache
 , pytest-cov
-, covCore
 , pytest-flakes
 , sphinx
 , mock
@@ -34,7 +33,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ httplib2 oauth oauth2 semantic-version ];
   nativeCheckInputs = [
-    flask httpretty oauthlib pyflakes pytest pytestcache pytest-cov covCore
+    flask httpretty oauthlib pyflakes pytest pytestcache pytest-cov 
     pytest-flakes sphinx mock chalice
   ];
 
