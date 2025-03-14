From: "Vlad Petrov" <oss@ejiek.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kirsch: 0.6.0 -> 0.6.1
Date: Fri, 14 Mar 2025 16:42:31 +0000
Message-ID: <389868.patch.00be5c885857@nixpkgs.nixlore.dev>
In-Reply-To: <389868@nixpkgs.nixlore.dev>
References: <389868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389868/commits/00be5c885857239422b204ae82e2c0e7d19e4722
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirsch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kirsch/package.nix b/pkgs/by-name/ki/kirsch/package.nix
index 02234f7c1a2d..294e575ddc40 100644
--- a/pkgs/by-name/ki/kirsch/package.nix
+++ b/pkgs/by-name/ki/kirsch/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kirsch";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchzip {
     url = "https://github.com/molarmanful/kirsch/releases/download/v${finalAttrs.version}/kirsch-release_v${finalAttrs.version}.zip";
-    hash = "sha256-rytN6FrT2JzwqS2otlg4nXUNCsO84pYtV+LEB8U8ZBE=";
+    hash = "sha256-6POi3N1JX6FFWHwqOlB3mrkHMYG+TJXz9URarbSPrZw=";
   };
 
   nativeBuildInputs = [ xorg.mkfontscale ];
