From: "TrollMii" <140972023+TrollMii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] Update pkgs/by-name/is/isobiscuit/default.nix
Date: Mon, 17 Mar 2025 13:58:27 +0000
Message-ID: <390678.patch.de5bfe562165@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/de5bfe562165ab96592b1ab24fb8317a31f345a7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/is/isobiscuit/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/default.nix b/pkgs/by-name/is/isobiscuit/default.nix
index 138b8cb8c951..59ca0a1d188c 100644
--- a/pkgs/by-name/is/isobiscuit/default.nix
+++ b/pkgs/by-name/is/isobiscuit/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchPypi,
-  buildPythonPackage,
   python3Packages,
 }:
 
