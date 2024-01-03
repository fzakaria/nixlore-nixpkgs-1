From: "Andrey" <34392986+TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] Update pkgs/by-name/ro/rogauracore/package.nix
Date: Wed, 03 Jan 2024 21:07:22 +0000
Message-ID: <278570.patch.2c7dc207859d@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/2c7dc207859d26b640d08dcaac43a306a1f24c27
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/ro/rogauracore/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
index 8a932e52893b..02d5b7dac5e2 100644
--- a/pkgs/by-name/ro/rogauracore/package.nix
+++ b/pkgs/by-name/ro/rogauracore/package.nix
@@ -35,8 +35,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    mv rogauracore $out/bin
+    install -Dm755 rogauracore $out/bin/
 
     runHook postInstall
   '';
