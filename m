From: "Ludanta Spirito" <guardspirit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Reorder
Date: Sat, 15 Feb 2025 23:31:39 +0000
Message-ID: <382436.patch.7c3ab3ffbea9@nixpkgs.nixlore.dev>
In-Reply-To: <382436@nixpkgs.nixlore.dev>
References: <382436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382436/commits/7c3ab3ffbea939d10947138ea2e60bad63864230
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modrinth-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 382db0755941..3cfb7e94c290 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -5,6 +5,8 @@
   alsa-lib,
   flite,
   glib-networking,
+  gsettings-desktop-schemas,
+  gtk3,
   jdk17,
   jdk21,
   jdk8,
@@ -22,8 +24,6 @@
   udev,
   wrapGAppsHook4,
   xorg,
-  gsettings-desktop-schemas,
-  gtk3,
 }:
 
 symlinkJoin {
