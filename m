From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squashfsTools: update hash to latest changes on 4.6.1 tag
Date: Mon, 30 Jun 2025 01:29:18 +0000
Message-ID: <421152.patch.b4d71aa5a696@nixpkgs.nixlore.dev>
In-Reply-To: <421152@nixpkgs.nixlore.dev>
References: <421152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421152/commits/b4d71aa5a6964d3e306de2b026e31e73f28be712
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While bootstrapping NixOS from source, I found that this package no
longer builds without the cache. Update the hash to make nixpkgs more
reproducible from source
---
 pkgs/by-name/sq/squashfsTools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/squashfsTools/package.nix b/pkgs/by-name/sq/squashfsTools/package.nix
index 8629b8f53943..ba1503968142 100644
--- a/pkgs/by-name/sq/squashfsTools/package.nix
+++ b/pkgs/by-name/sq/squashfsTools/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "plougher";
     repo = "squashfs-tools";
     rev = version;
-    hash = "sha256-C/awQpp1Q/0adx3YVNTq6ruEAzcjL5G7SkOCgpvAA50=";
+    hash = "sha256-fJ+Ijg0cj92abGe80+1swVeZamarVpnPYM7+izcPJ+k=";
   };
 
   patches = [
