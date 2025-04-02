From: "Divit Mittal" <17973568+DivitMittal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] whatsapp-for-mac: 2.24.23.82 -> 2.25.8.76
Date: Wed, 02 Apr 2025 05:53:11 +0000
Message-ID: <395382.patch.9b9f0c1a9cee@nixpkgs.nixlore.dev>
In-Reply-To: <395382@nixpkgs.nixlore.dev>
References: <395382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395382/commits/9b9f0c1a9cee8728c620b79fc7047028108a7fb9
X-GitHub-Login: DivitMittal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index 674b2322e0e2..3935cb41af06 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -10,7 +10,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.24.23.82";
+  version = "2.25.8.76";
 
   src = fetchzip {
     extension = "zip";
