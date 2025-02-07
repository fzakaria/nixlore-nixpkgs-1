From: "Jules Tamagnan" <jtamagnan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk-io: add meta.MainProgram
Date: Fri, 07 Feb 2025 17:48:00 +0000
Message-ID: <380149.patch.d5d0d5a96e2b@nixpkgs.nixlore.dev>
In-Reply-To: <380149@nixpkgs.nixlore.dev>
References: <380149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380149/commits/d5d0d5a96e2b89f14c817c47535f5581e258944e
X-GitHub-Login: jtamagnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-io/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/trunk-io/package.nix b/pkgs/by-name/tr/trunk-io/package.nix
index 6e965dc48b1e..51269ae99270 100644
--- a/pkgs/by-name/tr/trunk-io/package.nix
+++ b/pkgs/by-name/tr/trunk-io/package.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "trunk";
   };
 })
