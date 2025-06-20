From: "Romanos Skiadas" <rom.skiad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: remove me from maintainers
Date: Fri, 20 Jun 2025 15:45:45 +0000
Message-ID: <418467.patch.d096ae2640dc@nixpkgs.nixlore.dev>
In-Reply-To: <418467@nixpkgs.nixlore.dev>
References: <418467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418467/commits/d096ae2640dc577d73d0f519e583c9bf5fd9b91b
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't used it in years.
---
 pkgs/by-name/gn/gnucash/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index d47ecd67ed2b..926a0670edd5 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -188,7 +188,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
-      rski
       nevivurn
     ];
     platforms = platforms.unix;
