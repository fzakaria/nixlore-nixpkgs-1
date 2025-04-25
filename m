From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ophcrack: fix sourceforge mirror url
Date: Fri, 25 Apr 2025 06:59:35 +0000
Message-ID: <401652.patch.c9f4fa2c6944@nixpkgs.nixlore.dev>
In-Reply-To: <401652@nixpkgs.nixlore.dev>
References: <401652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401652/commits/c9f4fa2c69441aaf7dd31fab3745c8de07adf503
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index bee8b7dd76f6..3379e9818f60 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "3.8.0";
 
   src = fetchurl {
-    url = "mirror://ophcrack/ophcrack/${version}/ophcrack-${version}.tar.bz2";
+    url = "mirror://sourceforge/ophcrack/${version}/ophcrack-${version}.tar.bz2";
     hash = "sha256-BIpt9XmDo6WjGsfE7BLfFqpJ5lKilnbZPU75WdUK7uA=";
   };
 
