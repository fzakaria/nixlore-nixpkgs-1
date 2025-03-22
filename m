From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libserialport: enable on windows
Date: Sat, 22 Mar 2025 16:29:51 +0000
Message-ID: <392144.patch.db35edb2001b@nixpkgs.nixlore.dev>
In-Reply-To: <392144@nixpkgs.nixlore.dev>
References: <392144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392144/commits/db35edb2001b49d6bb080da731ea81136f8c390f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libserialport/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libserialport/package.nix b/pkgs/by-name/li/libserialport/package.nix
index 77f9c1a4d8e6..084b9c812648 100644
--- a/pkgs/by-name/li/libserialport/package.nix
+++ b/pkgs/by-name/li/libserialport/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross-platform shared library for serial port access";
     homepage = "https://sigrok.org/";
     license = lib.licenses.gpl3Plus;
-    platforms = with lib; platforms.linux ++ platforms.darwin;
+    platforms = with lib; platforms.linux ++ platforms.darwin ++ platforms.windows;
     maintainers = [ lib.maintainers.bjornfor ];
   };
 })
