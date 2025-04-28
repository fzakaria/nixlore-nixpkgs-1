From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bellows: 0.44.1 -> 0.44.2
Date: Mon, 28 Apr 2025 21:29:40 +0000
Message-ID: <402650.patch.3d008c9b6f3c@nixpkgs.nixlore.dev>
In-Reply-To: <402650@nixpkgs.nixlore.dev>
References: <402650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402650/commits/3d008c9b6f3cd294f3958470b18d0766e3e2164b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bellows/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bellows/default.nix b/pkgs/development/python-modules/bellows/default.nix
index 9bbbc35c7fcc..26dc63430c7d 100644
--- a/pkgs/development/python-modules/bellows/default.nix
+++ b/pkgs/development/python-modules/bellows/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "bellows";
-  version = "0.44.1";
+  version = "0.44.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "bellows";
     tag = version;
-    hash = "sha256-LxwKS4jh/ehYGxhU4lpmzXBWGacLtjq6c/lhBybLaRE=";
+    hash = "sha256-J58RTrnWI+4c2zUeEvLtz4pppL7OOr7tBoSPueL29H8=";
   };
 
   postPatch = ''
