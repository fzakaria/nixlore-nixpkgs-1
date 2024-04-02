From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listen1: 2.31.0 -> 2.32.0
Date: Tue, 02 Apr 2024 12:24:42 +0000
Message-ID: <300935.patch.cdda99cf717a@nixpkgs.nixlore.dev>
In-Reply-To: <300935@nixpkgs.nixlore.dev>
References: <300935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300935/commits/cdda99cf717a90752f1ddd72cee44a7cbf225d79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listen1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/listen1/package.nix b/pkgs/by-name/li/listen1/package.nix
index c240c56f6fdf..cf0ec27d6923 100644
--- a/pkgs/by-name/li/listen1/package.nix
+++ b/pkgs/by-name/li/listen1/package.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "listen1";
-  version = "2.31.0";
+  version = "2.32.0";
   src = fetchurl {
     url = "https://github.com/listen1/listen1_desktop/releases/download/v${version}/listen1_${version}_linux_x86_64.AppImage";
-    hash = "sha256-nYDKexVzVuwPmv/eK9cB0oASgXEZbrPrzqPu5OHk6NQ=";
+    hash = "sha256-+whoBVl3pg6pnM1DR7FiBFTU1i9MsauUnnU76mOF6Qk=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
