From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.dscribe: use pname instead of name
Date: Mon, 02 Dec 2024 23:20:27 +0000
Message-ID: <361250.patch.fc34c16e9f1d@nixpkgs.nixlore.dev>
In-Reply-To: <361250@nixpkgs.nixlore.dev>
References: <361250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361250/commits/fc34c16e9f1de05ede0bdfb6c7b855e7e16dfb06
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dscribe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dscribe/default.nix b/pkgs/development/python-modules/dscribe/default.nix
index 59ff3cdd88d3..f2cacd604524 100644
--- a/pkgs/development/python-modules/dscribe/default.nix
+++ b/pkgs/development/python-modules/dscribe/default.nix
@@ -11,7 +11,7 @@
 }:
 
 buildPythonPackage rec {
-  name = "dscribe";
+  pname = "dscribe";
   version = "2.1.1";
 
   src = fetchFromGitHub {
