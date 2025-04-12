From: "Jules Tamagnan" <jtamagnan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geoip2: remove unused mocket dependency
Date: Sat, 12 Apr 2025 20:06:53 +0000
Message-ID: <398203.patch.75c86052bffe@nixpkgs.nixlore.dev>
In-Reply-To: <398203@nixpkgs.nixlore.dev>
References: <398203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398203/commits/75c86052bffe7c9b20caa73da3776c6c04bf2549
X-GitHub-Login: jtamagnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoip2/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
index 605b7f67b1dc..01c3a58f6fb4 100644
--- a/pkgs/development/python-modules/geoip2/default.nix
+++ b/pkgs/development/python-modules/geoip2/default.nix
@@ -5,7 +5,6 @@
   fetchPypi,
   h11,
   maxminddb,
-  mocket,
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
@@ -43,7 +42,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     h11
-    mocket
     requests-mock
     pytestCheckHook
     pytest-httpserver
