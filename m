From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python312Packages.boto3: 1.34.131 -> 1.35.29
Date: Sat, 21 Sep 2024 04:28:47 +0000
Message-ID: <343421.patch.afb688c2265e@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421/commits/afb688c2265eb0c4ee5709f8885ceecca797c80c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index f6998d6400a2..2f28117ca2ea 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "boto";
     repo = "boto3";
     rev = "refs/tags/${version}";
-    hash = "sha256-fiUguOzNF9T3CcGD1mYl2b5QFbvBG8wNOd3Or2NR66E=";
+    hash = "sha256-4WP5E8LuuxWZi8DK8yOpvyy6isSfB4eFcbctkTEd3As=";
   };
 
   nativeBuildInputs = [
