From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs.pkgs.color-theme-solarized: remove samuelrivas from maintainers
Date: Sun, 07 Jan 2024 23:00:36 +0000
Message-ID: <279472.patch.510bff940270@nixpkgs.nixlore.dev>
In-Reply-To: <279472@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472/commits/510bff940270d1c26907d1d4cc470cf0e35fc0e9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This short package needs no more than one maintainer.
---
 .../manual-packages/color-theme-solarized/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
index 1ad8093e44a6..d705a65bde8b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
@@ -34,7 +34,7 @@ let
       homepage = "http://ethanschoonover.com/solarized";
       description = "Precision colors for machines and people; Emacs implementation";
       license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ samuelrivas AndersonTorres ];
+      maintainers = with lib.maintainers; [ AndersonTorres ];
     };
   };
 in
