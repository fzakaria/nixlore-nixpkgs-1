From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.py3status: 3.59 -> 3.60
Date: Sun, 01 Dec 2024 20:30:54 +0000
Message-ID: <360864.patch.8c71fb2edc79@nixpkgs.nixlore.dev>
In-Reply-To: <360864@nixpkgs.nixlore.dev>
References: <360864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360864/commits/8c71fb2edc7967b2ca11d3ead2ceda0d7127203a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.github.com/ultrabug/py3status/blob/3.60/CHANGELOG
(cherry picked from commit d08734b18ceb9b51d7e8198e5d1d32b6f9343715)
---
 pkgs/development/python-modules/py3status/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index 6977c970b16c..b75c71a7beeb 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -13,7 +13,6 @@
   libnotify,
   lm_sensors,
   procps,
-  pydbus,
   pygobject3,
   pyserial,
   pytz,
@@ -28,12 +27,12 @@
 
 buildPythonPackage rec {
   pname = "py3status";
-  version = "3.59";
+  version = "3.60";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3m/34xfPpe8T4yicbTtQtTqfq5Zz2T0AZl8fCKRg/CE=";
+    hash = "sha256-l7qlw3imOXY1nsNiFRB28Z6+uw+YGJGOO4GM7ryr1Q4=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +48,6 @@ buildPythonPackage rec {
     requests
     tzlocal
     i3ipc
-    pydbus
     pygobject3
     pyserial
     setuptools
