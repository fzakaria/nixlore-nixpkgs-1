From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nautilus-typeahead: bump AUR patch
Date: Mon, 19 Aug 2024 10:03:40 +0000
Message-ID: <335779.patch.61d1927a9b06@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779/commits/61d1927a9b06ac91827c43475ef6471228fdfc7f
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... by running the `updateScript`, namely `./update.sh`.

Changelog: https://aur.archlinux.org/cgit/aur.git/log/?h=nautilus-typeahead
---
 pkgs/by-name/na/nautilus-typeahead/patch.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nautilus-typeahead/patch.nix b/pkgs/by-name/na/nautilus-typeahead/patch.nix
index 492de594d63d..585d80307b9f 100644
--- a/pkgs/by-name/na/nautilus-typeahead/patch.nix
+++ b/pkgs/by-name/na/nautilus-typeahead/patch.nix
@@ -8,11 +8,11 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
 
   pname = "nautilus-typeahead";
-  pkgver = "46.1"; # base nautilus version for the AUR patch, not necessary the same as nixpkgs `nautilus.version`
+  pkgver = "46.2"; # base nautilus version for the AUR patch, not necessary the same as nixpkgs `nautilus.version`
   pkgrel = "1"; # revision number for the AUR package
   version = "${finalAttrs.pkgver}-${finalAttrs.pkgrel}";
-  rev = "f5f593bf36c41756a29d5112a10cf7ec70b8eafb";
-  outputHash = "sha256-bOPW7wRbEk+GMg29AKEGdlTyiYXg3r/tzTTYBkkK1r8=";
+  rev = "840ff0c85188a15fd7e5e726a2ad2bb5531add83";
+  outputHash = "sha256-Ov+9VpS4AHUpWqhApQhLUwKko0yMWEBghHGSFQYouaw=";
 
   name = "${finalAttrs.pname}-${finalAttrs.version}.patch";
 
