From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dd_rescue: Set mainProgram to `dd_rescue`
Date: Sat, 17 May 2025 11:02:23 +0000
Message-ID: <407889.patch.8bf69f427923@nixpkgs.nixlore.dev>
In-Reply-To: <407889@nixpkgs.nixlore.dev>
References: <407889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407889/commits/8bf69f4279234e0d3c1f40008df3668c44f1f1e2
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/dd/dd_rescue/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dd/dd_rescue/package.nix b/pkgs/by-name/dd/dd_rescue/package.nix
index 108dbab34865..e4db2fcefc0b 100644
--- a/pkgs/by-name/dd/dd_rescue/package.nix
+++ b/pkgs/by-name/dd/dd_rescue/package.nix
@@ -44,5 +44,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     homepage = "http://www.garloff.de/kurt/linux/ddrescue/";
     license = licenses.gpl2Plus;
+    mainProgram = "dd_rescue";
   };
 }
