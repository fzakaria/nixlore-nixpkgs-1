From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alsa-ucm-conf: add mvs as maintainer
Date: Sat, 07 Jun 2025 18:55:44 +0000
Message-ID: <414818.patch.23f824ccf6bf@nixpkgs.nixlore.dev>
In-Reply-To: <414818@nixpkgs.nixlore.dev>
References: <414818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414818/commits/23f824ccf6bfb7090f7bd8ead00d041612a709fa
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index 32d683877c74..d11c9b878e7e 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -52,7 +52,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
 
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.roastiek ];
+    maintainers = with lib.maintainers; [
+      roastiek
+      mvs
+    ];
+
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
 })
