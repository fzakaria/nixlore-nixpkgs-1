From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] keymapp: add afh as maintainer
Date: Sun, 27 Apr 2025 09:08:28 +0000
Message-ID: <402237.patch.fa95dd9c5d6d@nixpkgs.nixlore.dev>
In-Reply-To: <402237@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237/commits/fa95dd9c5d6de8bfaa369fa20be82ba4ae1c5b29
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymapp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
index d01ad8729826..e3cdc7a08794 100644
--- a/pkgs/by-name/ke/keymapp/package.nix
+++ b/pkgs/by-name/ke/keymapp/package.nix
@@ -38,6 +38,7 @@ let
     homepage = "https://www.zsa.io/flash/";
     description = "Application for ZSA keyboards";
     maintainers = with lib.maintainers; [
+      afh
       jankaifer
       shawn8901
     ];
