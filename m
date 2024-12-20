From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offensive-azure: disable auto update
Date: Fri, 20 Dec 2024 20:08:54 +0000
Message-ID: <366923.patch.e7765f0e115e@nixpkgs.nixlore.dev>
In-Reply-To: <366923@nixpkgs.nixlore.dev>
References: <366923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366923/commits/e7765f0e115ed5b611fae1b56f7cd490b25c07c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offensive-azure/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/of/offensive-azure/package.nix b/pkgs/by-name/of/offensive-azure/package.nix
index 0243bab6a458..5c715bf6ea67 100644
--- a/pkgs/by-name/of/offensive-azure/package.nix
+++ b/pkgs/by-name/of/offensive-azure/package.nix
@@ -6,6 +6,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "offensive-azure";
+  # nixpkgs-update: no auto update
   version = "0.4.10";
   format = "pyproject";
 
