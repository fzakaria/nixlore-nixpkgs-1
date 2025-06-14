From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmirage: Enable VAPI generation
Date: Sat, 14 Jun 2025 23:58:33 +0000
Message-ID: <416828.patch.b085efbc009b@nixpkgs.nixlore.dev>
In-Reply-To: <416828@nixpkgs.nixlore.dev>
References: <416828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416828/commits/b085efbc009ba8a2c69771516dadd963c83819c7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/applications/emulators/cdemu/libmirage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/cdemu/libmirage.nix b/pkgs/applications/emulators/cdemu/libmirage.nix
index 811dc33858cc..257ce5ea44ac 100644
--- a/pkgs/applications/emulators/cdemu/libmirage.nix
+++ b/pkgs/applications/emulators/cdemu/libmirage.nix
@@ -4,6 +4,7 @@
   cmake,
   pkg-config,
   gobject-introspection,
+  vala,
   glib,
   libsndfile,
   zlib,
@@ -48,6 +49,7 @@ stdenv.mkDerivation {
     pkg-config
     intltool
     gobject-introspection
+    vala
   ];
   propagatedBuildInputs = [
     pcre
