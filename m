From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.guidance-stitch: 0.1.4 -> 0.1.5
Date: Tue, 24 Jun 2025 17:54:11 +0000
Message-ID: <419641.patch.29c307117ba6@nixpkgs.nixlore.dev>
In-Reply-To: <419641@nixpkgs.nixlore.dev>
References: <419641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419641/commits/29c307117ba60a5590c51997540932355edfedbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guidance-stitch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guidance-stitch/default.nix b/pkgs/development/python-modules/guidance-stitch/default.nix
index 27a0c17bf2dd..403f774ee611 100644
--- a/pkgs/development/python-modules/guidance-stitch/default.nix
+++ b/pkgs/development/python-modules/guidance-stitch/default.nix
@@ -20,13 +20,13 @@
 
 buildPythonPackage rec {
   pname = "guidance-stitch";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "guidance_stitch";
     inherit version;
-    hash = "sha256-Wthz02C2AU6hzQ+TTGs+sI73ejwHQRCStZXZts0i1+w=";
+    hash = "sha256-Kg0O3oZds4eFfUlKe8sakDYhwT9XGGnN4RCcLFVpzZU=";
   };
 
   build-system = [
