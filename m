From: "Corbin Wunderlich" <corbin.wunderlich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualgl: add corbinwunderlich as maintainer
Date: Tue, 04 Mar 2025 16:08:45 +0000
Message-ID: <387038.patch.83a3a309878f@nixpkgs.nixlore.dev>
In-Reply-To: <387038@nixpkgs.nixlore.dev>
References: <387038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387038/commits/83a3a309878fdfb54c24c52697dcd9e30831ef71
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/virtualgl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/virtualgl/default.nix b/pkgs/tools/X11/virtualgl/default.nix
index 8bba4afa1fe6..6c434cb76bde 100644
--- a/pkgs/tools/X11/virtualgl/default.nix
+++ b/pkgs/tools/X11/virtualgl/default.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       abbradar
+      corbinwunderlich
     ];
   };
 }
