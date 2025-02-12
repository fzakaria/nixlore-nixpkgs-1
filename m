From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckan: add nullcube to maintainers
Date: Wed, 12 Feb 2025 09:55:54 +0000
Message-ID: <381417.patch.bbfa15a71d06@nixpkgs.nixlore.dev>
In-Reply-To: <381417@nixpkgs.nixlore.dev>
References: <381417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381417/commits/bbfa15a71d06c3afea8efa70ddee4232e76b04cf
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ck/ckan/package.nix b/pkgs/by-name/ck/ckan/package.nix
index d7e846f579a6..14fce13de723 100644
--- a/pkgs/by-name/ck/ckan/package.nix
+++ b/pkgs/by-name/ck/ckan/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       Baughn
       ymarkus
+      nullcube
     ];
     platforms = platforms.all;
   };
