From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fix maintainers
Date: Sun, 23 Feb 2025 00:14:41 +0000
Message-ID: <384374.patch.af1a574541e8@nixpkgs.nixlore.dev>
In-Reply-To: <384374@nixpkgs.nixlore.dev>
References: <384374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384374/commits/af1a574541e8c7c75c2dd3169041e60f3445b718
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/find_dc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/find_dc/package.nix b/pkgs/by-name/fi/find_dc/package.nix
index 51a34e1930db..a2522101f79e 100644
--- a/pkgs/by-name/fi/find_dc/package.nix
+++ b/pkgs/by-name/fi/find_dc/package.nix
@@ -8,17 +8,17 @@ pkgs.buildGoModule rec {
     owner = "0xthefr34k";
     repo = "find_dc";
     rev = "v${version}";
-    hash = "sha256-rPw0H2jlCyeAKGLCR1Gvisv+hHCCmyRWi1k+i5zzxTg=";  # Replace with correct hash
+    hash = "sha256-rPw0H2jlCyeAKGLCR1Gvisv+hHCCmyRWi1k+i5zzxTg=";
   };
 
-  vendorHash = null;  # No vendor dependencies
+  vendorHash = null;
 
   meta = {
     description = "find_dc is a Go-based tool to process nxc output and find domain controllers.";
     homepage = "https://github.com/0xthefr34k/find_dc";
     license = pkgs.lib.licenses.mit;
-    maintainers = [ "0xthefr34k" ];
-    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ 0xthefr34k ];
+    platforms = lib.platforms.unix;
   };
 }
 
