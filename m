From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-engineio: 4.15.1 -> 4.15.3
Date: Fri, 11 Dec 2026 22:51:40 +0000
Message-ID: <601069.patch.9cd3b9a080bb@nixpkgs.nixlore.dev>
In-Reply-To: <601069@nixpkgs.nixlore.dev>
References: <601069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601069/commits/9cd3b9a080bb30e7e43e72b03002b77642cd3d70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-engineio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-engineio/default.nix b/pkgs/development/python-modules/python-engineio/default.nix
index 3b9005e0752e..6cf7c04c416d 100644
--- a/pkgs/development/python-modules/python-engineio/default.nix
+++ b/pkgs/development/python-modules/python-engineio/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "python-engineio";
-  version = "4.15.1";
+  version = "4.15.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "python-engineio";
     tag = "v${version}";
-    hash = "sha256-eGpTAzOKuaCT+oj88RIkxXAQceNFnBG/9s6ht6GBNbw=";
+    hash = "sha256-6FGULDhFfge/SZIgseh/AUJ9qkutSotOgRIeZZfG7II=";
   };
 
   build-system = [ setuptools ];
