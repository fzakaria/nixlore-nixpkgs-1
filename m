From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rygel: include the PipeWire GStreamer plugin
Date: Wed, 13 Nov 2024 00:32:34 +0000
Message-ID: <355558.patch.816a7437f985@nixpkgs.nixlore.dev>
In-Reply-To: <355558@nixpkgs.nixlore.dev>
References: <355558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355558/commits/816a7437f985fc136fe991f4e264856ecfbc8323
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/rygel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index cc5fb932eaec..ef80b1b35a39 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -23,6 +23,7 @@
   libsoup_3,
   gtk3,
   libmediaart,
+  pipewire,
   sqlite,
   systemd,
   tinysparql,
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
       libsoup_3
       gtk3
       libmediaart
+      pipewire
       sqlite
       systemd
       tinysparql
