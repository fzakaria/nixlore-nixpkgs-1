From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] simutrans: revert pak192.comic 0.7.1 -> 0.6
Date: Wed, 01 May 2024 23:52:01 +0000
Message-ID: <308395.patch.3f35928fb37b@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/3f35928fb37b376b01497c3d4b9e4fb440181874
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.7.1 is for simutrans nightly; it expects a version of simutrans about
2 years newer than 123.0.1

0.6 is the version that lines up with 123.0.1
---
 pkgs/by-name/si/simutrans/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 645c8773e5de..a64a18ec6932 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -189,8 +189,8 @@ let
         };
 
         "pak192.comic" = {
-          url = "https://github.com/Flemmbrav/Pak192.Comic/releases/download/V0.7.1/pak192.comic-serverset.zip";
-          hash = "sha256-T3FdreBWA76wGdPSSF0G0YWQoPsmancJe2Nl7akFBz0=";
+          url = "https://github.com/Flemmbrav/Pak192.Comic/releases/download/V0.6/pak192.comic-serverset.zip";
+          hash = "sha256-1TXSiRrulcUM/bfHmADau5p0OD0mESn0hhOtMn355/Q=";
         };
       };
 
