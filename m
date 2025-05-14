From: "Jennifer Zhou" <jennifer@jezh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] Apply suggestions from code review
Date: Wed, 14 May 2025 10:24:25 +0000
Message-ID: <406990.patch.ee7428511c92@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/ee7428511c9230e8db735c98b17d218d31a6b0dc
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/dm/dm-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dm-mono/package.nix b/pkgs/by-name/dm/dm-mono/package.nix
index 3f1073c85e8b..48135ab07c9f 100644
--- a/pkgs/by-name/dm/dm-mono/package.nix
+++ b/pkgs/by-name/dm/dm-mono/package.nix
@@ -4,9 +4,9 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "dm-mono";
-  version = "0.0";
+  version = "1.0-unstable-2020-04-15";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
