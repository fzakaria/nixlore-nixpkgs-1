From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kakasi: replace `--replace` with `--replace-quiet`.
Date: Sat, 28 Dec 2024 19:52:52 +0000
Message-ID: <368909.patch.1cc583ea184d@nixpkgs.nixlore.dev>
In-Reply-To: <368909@nixpkgs.nixlore.dev>
References: <368909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368909/commits/1cc583ea184d7523aed4f4cbe48605832e148b49
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakasi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kakasi/package.nix b/pkgs/by-name/ka/kakasi/package.nix
index cd7b803ced09..c5623479ae04 100644
--- a/pkgs/by-name/ka/kakasi/package.nix
+++ b/pkgs/by-name/ka/kakasi/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     for a in tests/kakasi-* ; do
       substituteInPlace $a \
-        --replace "/bin/echo" echo
+        --replace-quiet "/bin/echo" echo
     done
   '';
 
