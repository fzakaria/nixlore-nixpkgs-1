From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanilla-wiiu: 0-unstable-2026-11-30 -> 0-unstable-2026-12-09
Date: Fri, 11 Dec 2026 21:27:28 +0000
Message-ID: <601030.patch.2c849cb36ada@nixpkgs.nixlore.dev>
In-Reply-To: <601030@nixpkgs.nixlore.dev>
References: <601030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601030/commits/2c849cb36ada819ec798fd453f7674786466dc82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanilla-wiiu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
index 545f258ee219..68f58cf7e77a 100644
--- a/pkgs/by-name/va/vanilla-wiiu/package.nix
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation {
   pname = "vanilla-wiiu";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "vanilla-wiiu";
     repo = "vanilla";
-    rev = "dd448ec4b85a97e055b8ede3c5df799dd5ce9f0f";
-    hash = "sha256-vyARuyUPwxWXisQYqEXWlyLtpPLJgdKQFBGTCdyxM5c=";
+    rev = "9f205694e2f940278ae335adb370c8b660aa7195";
+    hash = "sha256-Ca/6R/1WLD44ArWhnPJ3CcPDyIihe32FUSpW4DgUES8=";
   };
 
   strictDeps = true;
