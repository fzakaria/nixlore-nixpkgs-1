From: "Andrey" <34392986+TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] Update pkgs/tools/misc/rogauracore/default.nix
Date: Wed, 03 Jan 2024 21:07:14 +0000
Message-ID: <278570.patch.c99a9aa5a4d6@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/c99a9aa5a4d69837327dd963aae00dbd0f115d7e
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/tools/misc/rogauracore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/rogauracore/default.nix b/pkgs/tools/misc/rogauracore/default.nix
index 57342e483411..8f545ecf7e3c 100644
--- a/pkgs/tools/misc/rogauracore/default.nix
+++ b/pkgs/tools/misc/rogauracore/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     url = "https://github.com/wroberts/rogauracore";
     rev = "a872431a59e47c1ab0b2a523e413723bdcd93a6e";
-    sha256 = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
+    hash = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
   };
 
   buildInputs = [
