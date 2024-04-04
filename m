From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuifimanager: fix inconsistency in pname
Date: Thu, 04 Apr 2024 03:46:28 +0000
Message-ID: <301430.patch.1854d39fb09a@nixpkgs.nixlore.dev>
In-Reply-To: <301430@nixpkgs.nixlore.dev>
References: <301430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301430/commits/1854d39fb09acbf2cf9eab4a29ac650d4d9c4da5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuifimanager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuifimanager/package.nix b/pkgs/by-name/tu/tuifimanager/package.nix
index a3c521344dfd..aaa4902933fa 100644
--- a/pkgs/by-name/tu/tuifimanager/package.nix
+++ b/pkgs/by-name/tu/tuifimanager/package.nix
@@ -4,7 +4,7 @@
 }:
 
 python3.pkgs.buildPythonApplication rec {
-  pname = "tuifi-manager";
+  pname = "tuifimanager";
   version = "3.3.5";
   format = "pyproject";
 
