From: "luigifab" <31816829+luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fix syntax
Date: Tue, 17 Jun 2025 08:31:31 +0000
Message-ID: <417475.patch.dcc4258c8bd2@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475/commits/dcc4258c8bd2a3b7ce0fa73fee5172f869b92706
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
index 4f81b7fc4d5a..cde80ca94834 100644
--- a/pkgs/by-name/aw/awf/package.nix
+++ b/pkgs/by-name/aw/awf/package.nix
@@ -9,7 +9,7 @@
   libnotify,
   hicolor-icon-theme,
   pkg-config,
-  wrapGAppsHook3
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
