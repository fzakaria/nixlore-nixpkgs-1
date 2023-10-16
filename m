From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.siuba: 0.4.2 -> 0.4.4
Date: Mon, 16 Oct 2023 04:56:02 +0000
Message-ID: <261325.patch.bb47d9f01b4f@nixpkgs.nixlore.dev>
In-Reply-To: <261325@nixpkgs.nixlore.dev>
References: <261325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261325/commits/bb47d9f01b4f939c8c3b664fff6424fa97a1ffb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/siuba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/siuba/default.nix b/pkgs/development/python-modules/siuba/default.nix
index a77e737075b7..0974f3bbfe83 100644
--- a/pkgs/development/python-modules/siuba/default.nix
+++ b/pkgs/development/python-modules/siuba/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "siuba";
-  version = "0.4.2";
+  version = "0.4.4";
   disabled = pythonOlder "3.7";
 
   format = "setuptools";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "machow";
     repo = "siuba";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Q2nkK51bmIO2OcBuWu+u7yB8UmaqiZJXpuxXcytTlUY=";
+    hash = "sha256-rd/yQH3sbZqQAQ1AN44vChe30GMJuIlZj3Ccfv1m3lU=";
   };
 
   propagatedBuildInputs = [
