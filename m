From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] signal-desktop-source: bump SOURCE_DATE_EPOCH
Date: Tue, 01 Apr 2025 17:44:54 +0000
Message-ID: <395239.patch.0bf7e46300dd@nixpkgs.nixlore.dev>
In-Reply-To: <395239@nixpkgs.nixlore.dev>
References: <395239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395239/commits/0bf7e46300dda6ab9400f1eac31c8191f9a7816a
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop-source/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
index e50e896c7aca..183afb777715 100644
--- a/pkgs/by-name/si/signal-desktop-source/package.nix
+++ b/pkgs/by-name/si/signal-desktop-source/package.nix
@@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     SIGNAL_ENV = "production";
-    SOURCE_DATE_EPOCH = 1741810629;
+    SOURCE_DATE_EPOCH = 1743538878;
   };
 
   preBuild = ''
