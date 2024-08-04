From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] squash! python3.apt-repo: init at 0-unstable-2023-09-27
Date: Sun, 04 Aug 2024 16:44:23 +0000
Message-ID: <332292.patch.e0135053da42@nixpkgs.nixlore.dev>
In-Reply-To: <332292@nixpkgs.nixlore.dev>
References: <332292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332292/commits/e0135053da4208e859adf1fba410af58408c2c1a
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/apt-repo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
index 5b0f7e76844e..b2b2a831c32a 100644
--- a/pkgs/development/python-modules/apt-repo/default.nix
+++ b/pkgs/development/python-modules/apt-repo/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "apt-repo";
-  version = "0-unstable-2023-09-27";
+  version = "0.5-unstable-2023-09-27";
   pyproject = true;
   disabled = pythonOlder "3.5";
 
