From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.bloodhound-py: 1.7.1 -> 1.7.2
Date: Sat, 13 Jan 2024 17:29:32 +0000
Message-ID: <280775.patch.62d728844eec@nixpkgs.nixlore.dev>
In-Reply-To: <280775@nixpkgs.nixlore.dev>
References: <280775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280775/commits/62d728844eecc1bc47ab163eefbef3e7e5840ac2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bloodhound-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bloodhound-py/default.nix b/pkgs/development/python-modules/bloodhound-py/default.nix
index 8d2c8e3ad444..f979ba8c7ddc 100644
--- a/pkgs/development/python-modules/bloodhound-py/default.nix
+++ b/pkgs/development/python-modules/bloodhound-py/default.nix
@@ -4,12 +4,12 @@
 }:
 python3.pkgs.buildPythonPackage rec {
   pname = "bloodhound-py";
-  version = "1.7.1";
+  version = "1.7.2";
 
   src = fetchPypi {
     inherit version;
     pname = "bloodhound";
-    hash = "sha256-BryByUo9FCSrrJgXoXoVPBjpmh32I0xRoeKBsYj8nSE=";
+    hash = "sha256-USZU19dLppoq19+JMFtiojyJk6bj96nP2JQDq7JFkHM=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
