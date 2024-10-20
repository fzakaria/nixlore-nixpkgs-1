From: "Vieta" <94648307+yVieta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mercury: add vieta to maintainers
Date: Sun, 20 Oct 2024 12:33:12 +0000
Message-ID: <350011.patch.90190ac71c30@nixpkgs.nixlore.dev>
In-Reply-To: <350011@nixpkgs.nixlore.dev>
References: <350011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350011/commits/90190ac71c30d588983fe3c5c846854da925c00e
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/development/compilers/mercury/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mercury/default.nix b/pkgs/development/compilers/mercury/default.nix
index d2e15dc6fc23..235915f19a5e 100644
--- a/pkgs/development/compilers/mercury/default.nix
+++ b/pkgs/development/compilers/mercury/default.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation rec {
     changelog   = "https://dl.mercurylang.org/release/release-notes-${version}.html";
     license     = lib.licenses.gpl2Only;
     platforms   = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ vieta ];
   };
 }
