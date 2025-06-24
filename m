From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] which: add mdaniels5757 as maintainer
Date: Tue, 24 Jun 2025 03:07:42 +0000
Message-ID: <419440.patch.3b3b049396e2@nixpkgs.nixlore.dev>
In-Reply-To: <419440@nixpkgs.nixlore.dev>
References: <419440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419440/commits/3b3b049396e250d1fc9d0fc8d59ab2e8b69be7a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91e5b8158cda97bfda7850039b4e8e643a548016)
---
 pkgs/by-name/wh/which/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wh/which/package.nix b/pkgs/by-name/wh/which/package.nix
index b58c7fa85ae7..c03d7a711da9 100644
--- a/pkgs/by-name/wh/which/package.nix
+++ b/pkgs/by-name/wh/which/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/which/";
     description = "Shows the full path of (shell) commands";
     license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
     mainProgram = "which";
     platforms = lib.platforms.all;
   };
