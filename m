From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hikari: format using nixfmt
Date: Thu, 14 Nov 2024 11:27:08 +0000
Message-ID: <355886.patch.d4246a0c9054@nixpkgs.nixlore.dev>
In-Reply-To: <355886@nixpkgs.nixlore.dev>
References: <355886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355886/commits/d4246a0c9054898a6053d6e8d5a0e736646ca37c
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
index 92a26c231d0c..20ce85709640 100644
--- a/pkgs/development/python-modules/hikari/default.nix
+++ b/pkgs/development/python-modules/hikari/default.nix
@@ -35,7 +35,6 @@ buildPythonPackage rec {
     '';
   };
 
-
   propagatedBuildInputs = [
     aiohttp
     attrs
@@ -71,6 +70,9 @@ buildPythonPackage rec {
     homepage = "https://www.hikari-py.dev/";
     changelog = "https://github.com/hikari-py/hikari/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tomodachi94 sigmanificient ];
+    maintainers = with lib.maintainers; [
+      tomodachi94
+      sigmanificient
+    ];
   };
 }
