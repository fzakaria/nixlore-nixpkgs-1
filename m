From: "Valentino" <65391343+luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added missing mainProgram option
Date: Sun, 12 May 2024 20:07:13 +0000
Message-ID: <311163.patch.c22931f8a383@nixpkgs.nixlore.dev>
In-Reply-To: <311163@nixpkgs.nixlore.dev>
References: <311163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311163/commits/c22931f8a383f2373b89960f1d1ec5f23858e250
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ht/httpie-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ht/httpie-desktop/package.nix b/pkgs/by-name/ht/httpie-desktop/package.nix
index 33b7c4d62004..e8f3dbb1c02d 100644
--- a/pkgs/by-name/ht/httpie-desktop/package.nix
+++ b/pkgs/by-name/ht/httpie-desktop/package.nix
@@ -17,6 +17,7 @@ appimageTools.wrapType2 rec {
     homepage = "https://github.com/httpie/desktop";
     license = licenses.unfree;
     maintainers = with maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "httpie-desktop";
     platforms = [ "x86_64-linux" ];
   };
 }
