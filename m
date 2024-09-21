From: "Yugen" <134605846+i01011001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update default.nix
Date: Sat, 21 Sep 2024 08:10:05 +0000
Message-ID: <343451.patch.cf1bb1ffe7f7@nixpkgs.nixlore.dev>
In-Reply-To: <343451@nixpkgs.nixlore.dev>
References: <343451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343451/commits/cf1bb1ffe7f7686400647bda568ca19038fe618b
X-GitHub-Login: i01011001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixed wrong hash
---
 pkgs/development/libraries/libunistring091/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libunistring091/default.nix b/pkgs/development/libraries/libunistring091/default.nix
index a01e3e3bcaa9..a42889ff03da 100644
--- a/pkgs/development/libraries/libunistring091/default.nix
+++ b/pkgs/development/libraries/libunistring091/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnu/libunistring/libunistring-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/W1WYvpwZIfEg0mnWLV7wUnOlOxsMGJOyf3Ec86rvI4=";
+    hash = "sha256-qC5bMzM5qI6kYI5GNUeaHPsuAar7kl4SkLZXENQ/YQs=";
   };
 
   outputs = [
