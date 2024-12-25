From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lzwolf: sha256 -> hash
Date: Wed, 25 Dec 2024 20:07:29 +0000
Message-ID: <368178.patch.83378e0387a5@nixpkgs.nixlore.dev>
In-Reply-To: <368178@nixpkgs.nixlore.dev>
References: <368178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368178/commits/83378e0387a5a0e3f6e29746ea5d0d2875c0f55f
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like sha256 will eventually be deprecated in favor of hash:
<https://github.com/NixOS/nixpkgs/issues/325892>.
---
 pkgs/games/lzwolf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/lzwolf/default.nix b/pkgs/games/lzwolf/default.nix
index 2d68ed1d5462..44551efd384a 100644
--- a/pkgs/games/lzwolf/default.nix
+++ b/pkgs/games/lzwolf/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     owner = "linuxwolf6";
     repo = "lzwolf";
     rev = "a24190604296e16941c601b57afe4350462fc659";
-    sha256 = "sha256-CtBdvk6LXb/ll92Fxig/M4t4QNj8dNFJYd8F99b47kQ=";
+    hash = "sha256-CtBdvk6LXb/ll92Fxig/M4t4QNj8dNFJYd8F99b47kQ=";
   };
 
   patches = [
