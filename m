From: "TrollMii" <140972023+TrollMii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/36] Update pkgs/by-name/is/isobiscuit/package.nix
Date: Mon, 17 Mar 2025 13:58:24 +0000
Message-ID: <390678.patch.4bfe73848fe9@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/4bfe73848fe956c4bbbb4e0be6d5d19692e3b368
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/is/isobiscuit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 570547d5c7d2..6c2606d28df9 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   python3Packages,
-  ...
 }:
 
 buildPythonPackage rec {
