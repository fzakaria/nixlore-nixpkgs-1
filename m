From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] uncommented version and changed it to rev so as not to break winetricks.nix
Date: Tue, 03 Jun 2025 19:26:10 +0000
Message-ID: <413699.patch.6cd913649dc8@nixpkgs.nixlore.dev>
In-Reply-To: <413699@nixpkgs.nixlore.dev>
References: <413699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413699/commits/6cd913649dc8eac46e3b705b526e92b58220487b
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index f3a9d8935a07..69e720f47861 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -244,7 +244,7 @@ rec {
     hash = "";
     owner = "Winetricks";
     repo = "winetricks";
-    rev = "00427b6";
+    rev = version;
 
     updateScript = writeShellScript "update-winetricks" ''
       ${updateScriptPreamble}
