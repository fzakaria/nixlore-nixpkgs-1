From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xwayland: annotate why we use mesa
Date: Wed, 22 Jan 2025 06:41:49 +0000
Message-ID: <375759.patch.7891706d8e5a@nixpkgs.nixlore.dev>
In-Reply-To: <375759@nixpkgs.nixlore.dev>
References: <375759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375759/commits/7891706d8e5a7f72e4bdd7117b7a0dcc3baa6a4e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/xwayland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index eb46bb349a43..ba9766ed339f 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
       libxkbfile
       libxshmfence
       libxcvt
-      mesa
+      mesa # uses dri_interface.h
       openssl
       pixman
       systemd
