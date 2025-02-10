From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden-desktop: remove unused inputs
Date: Mon, 10 Feb 2025 22:15:16 +0000
Message-ID: <381008.patch.1d30d4c92426@nixpkgs.nixlore.dev>
In-Reply-To: <381008@nixpkgs.nixlore.dev>
References: <381008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381008/commits/1d30d4c92426e0e7d8a242097c207c761c17e4d2
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 697fb604aee7..ab168b804a28 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -4,8 +4,6 @@
   cargo,
   copyDesktopItems,
   electron_34,
-  esbuild,
-  buildGoModule,
   fetchFromGitHub,
   gnome-keyring,
   jq,
