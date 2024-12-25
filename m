From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ecwolf: sha256 -> hash
Date: Wed, 25 Dec 2024 20:07:27 +0000
Message-ID: <368178.patch.d1d588d40216@nixpkgs.nixlore.dev>
In-Reply-To: <368178@nixpkgs.nixlore.dev>
References: <368178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368178/commits/d1d588d4021675478d21054b2cbbc14871bcd389
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like sha256 will eventually be deprecated in favor of hash:
<https://github.com/NixOS/nixpkgs/issues/325892>.
---
 pkgs/by-name/ec/ecwolf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index dee16bc3d3b0..f8c3a8fe638a 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ecwolf";
     repo = "ecwolf";
     rev = "refs/tags/${finalAttrs.version}";
-    sha256 = "V2pSP8i20zB50WtUMujzij+ISSupdQQ/oCYYrOaTU1g=";
+    hash = "sha256-V2pSP8i20zB50WtUMujzij+ISSupdQQ/oCYYrOaTU1g=";
   };
 
   patches = [
