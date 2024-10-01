From: "Logger" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: libcava 0.10.2 -> 0.10.3
Date: Tue, 01 Oct 2024 20:49:08 +0000
Message-ID: <345774.patch.f00a2b79fb46@nixpkgs.nixlore.dev>
In-Reply-To: <345774@nixpkgs.nixlore.dev>
References: <345774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345774/commits/f00a2b79fb465604837cecd8934103b2b39443af
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the libcava dependency in waybar to version 0.10.3 to include the latest fixes and improvements.
Via Alexays/Waybar#3426 (comment)
---
 pkgs/by-name/wa/waybar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index 2c2cc2c2535f..7f5c9ad4432b 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -78,8 +78,8 @@ let
   libcava.src = fetchFromGitHub {
     owner = "LukashonakV";
     repo = "cava";
-    rev = "0.10.2";
-    hash = "sha256-jU7RQV2txruu/nUUl0TzjK4nai7G38J1rcTjO7UXumY=";
+    rev = "0.10.3";
+    hash = "sha256-ZDFbI69ECsUTjbhlw2kHRufZbQMu+FQSMmncCJ5pagg=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
