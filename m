From: "Andrey" <34392986+TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] Update pkgs/tools/misc/rogauracore/default.nix
Date: Wed, 03 Jan 2024 21:07:12 +0000
Message-ID: <278570.patch.919956e5ed65@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/919956e5ed65b418a4ae27375734a3510797486e
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/tools/misc/rogauracore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/rogauracore/default.nix b/pkgs/tools/misc/rogauracore/default.nix
index 8c94f8c7f2ba..9c38903a811b 100644
--- a/pkgs/tools/misc/rogauracore/default.nix
+++ b/pkgs/tools/misc/rogauracore/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   pname = "rogauracore";
   version = "1.6.0";
 
-  src = fetchgit {
+  src = fetchFromGitHub {
     url = "https://github.com/wroberts/rogauracore";
     rev = "a872431a59e47c1ab0b2a523e413723bdcd93a6e";
     sha256 = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
