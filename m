From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whatsie: 4.15.3 -> 4.15.5
Date: Sat, 10 Aug 2024 14:52:00 +0000
Message-ID: <333700.patch.5889366f368e@nixpkgs.nixlore.dev>
In-Reply-To: <333700@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700/commits/5889366f368e07c3ee7f8a54edc708ea7846cb32
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
index f92335885d79..4dd661666803 100644
--- a/pkgs/by-name/wh/whatsie/package.nix
+++ b/pkgs/by-name/wh/whatsie/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatsie";
-  version = "4.15.3";
+  version = "4.15.5";
 
   src = fetchFromGitHub {
     owner = "keshavbhatt";
     repo = "whatsie";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-fbbyh8Q1jbKY+4ZEexDvIrhdcP+uCYAnhtUQsSqS0jw=";
+    hash = "sha256-6tczt9oPtcKvA59YqRHGOE2VFQLRNbyHpCJ6b4kzgks=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
