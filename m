From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 253 -> 254
Date: Sun, 21 Jan 2024 09:11:27 +0000
Message-ID: <282530.patch.9c13e1057458@nixpkgs.nixlore.dev>
In-Reply-To: <282530@nixpkgs.nixlore.dev>
References: <282530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282530/commits/9c13e10574582c0f2e8f256751fb0c76fb6a2510
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-254-released/
---
 pkgs/tools/misc/diffoscope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index b9c8b62f58ef..dea8deaffd67 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -79,11 +79,11 @@
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python3.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "253";
+  version = "254";
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-xI+SIEUPKFxz7sk9qqE1ibSJX0WRPnJEpco0Mqv7Wp8=";
+    hash = "sha256-LsRJUFrWMo9OiKL0/yBokAxY0b4gMGVRHyWMS1zhDjE=";
   };
 
   outputs = [
