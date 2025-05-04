From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] style: formatting file
Date: Sun, 04 May 2025 23:25:26 +0000
Message-ID: <404242.patch.4f3619c7f18b@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/4f3619c7f18b14a51dc580a5e934f0bd33d1fd71
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalar/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 3cf58a2e720e..f1aaf25f1d48 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
     copyDesktopItems
   ];
 
-
   installPhase = ''
     runHook preInstall
 
