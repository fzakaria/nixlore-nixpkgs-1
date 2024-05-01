From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] simutrans: update hashes for pak{64,128}.german (what? why?)
Date: Wed, 01 May 2024 23:52:06 +0000
Message-ID: <308395.patch.5a5111687bd6@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/5a5111687bd627f4325e498deb9c5e421946cb26
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 84fd0e6cae22..6ab7a02ab9a8 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -115,7 +115,7 @@ let
         "pak64.german" = {
           url = "https://simutrans-germany.com/pak.german/pak64.german_0-124-0-0-2_full.zip";
           prefix = "/pak64.german";
-          hash = "sha256-EMT4IqvsoG1FYvvWUcqR7sur0ERDfApC/iVEJKp3Prw=";
+          hash = "sha256-gNTM85/WcqnnLS/9j+IeN9KNyrRTVH+m7qkcRHeFmo4=";
         };
         "pak64.ho-scale" = {
           url = "http://simutrans.bilkinfo.de/pak64.ho-scale-latest.tar.gz";
@@ -194,7 +194,7 @@ let
             "PAK128.german_2.2_for_ST_124.0.zip"
           ];
           prefix = "/PAK128.german";
-          hash = "sha256-QafYmTFq8zb2NdH6EThQi9Zb+xmCqbxYABaEfzotPg0=";
+          hash = "sha256-hs8R7+MKCdGR1ahgUg6tggrMTejDexSgPFLieerTqMg=";
         };
         "pak128.japan" = {
           fetcher = fetchcab;
