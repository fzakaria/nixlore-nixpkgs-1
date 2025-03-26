From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rush: add `meta.mainProgram`
Date: Wed, 26 Mar 2025 15:02:18 +0000
Message-ID: <393406.patch.14434a98430d@nixpkgs.nixlore.dev>
In-Reply-To: <393406@nixpkgs.nixlore.dev>
References: <393406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393406/commits/14434a98430d7fb6662f79da3990b9d0e379d3d6
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppress warnings when using `lib.getExe`.
---
 pkgs/by-name/ru/rush/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rush/package.nix b/pkgs/by-name/ru/rush/package.nix
index 0efa21b7f8fb..bc48c78c07b8 100644
--- a/pkgs/by-name/ru/rush/package.nix
+++ b/pkgs/by-name/ru/rush/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = {
+    mainProgram = "rush";
     broken = stdenv.hostPlatform.isDarwin;
     description = "Restricted User Shell";
 
