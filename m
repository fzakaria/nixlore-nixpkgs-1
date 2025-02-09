From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] tiny8086: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:38 +0000
Message-ID: <380760.patch.4fcc32f3498c@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/4fcc32f3498c0a0537f1b003719adde3d8c4b981
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny8086/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tiny8086/package.nix b/pkgs/by-name/ti/tiny8086/package.nix
index 94b55902c72d..59241d28e736 100644
--- a/pkgs/by-name/ti/tiny8086/package.nix
+++ b/pkgs/by-name/ti/tiny8086/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
       "unobfuscated" version :)
     '';
     license = licenses.mit;
-    maintainers = [ maintainers.AndersonTorres ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "8086tiny";
   };
