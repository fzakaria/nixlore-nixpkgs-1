From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] megatools: 1.11.0 -> 1.11.1
Date: Fri, 14 Jun 2024 18:01:16 +0000
Message-ID: <319867.patch.1201062e52f2@nixpkgs.nixlore.dev>
In-Reply-To: <319867@nixpkgs.nixlore.dev>
References: <319867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319867/commits/1201062e52f2839a2a1846525db79edbc37a6919
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megatools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 1661b84a15e2..271f71f34837 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "megatools";
-  version = "1.11.0";
+  version = "1.11.1";
 
   src = fetchgit {
     url = "https://megous.com/git/megatools";
     rev = finalAttrs.version;
-    hash = "sha256-Q9hMJBQBenufubbmeAw8Q8w+Oo+UcZLWathKNDwTv3s=";
+    hash = "sha256-AdvQqaRTsKTqdfNfFiWtA9mIPVGuui+Ru9TUARVG0+Q=";
   };
 
   outputs = [ "out" "doc" "man" ];
