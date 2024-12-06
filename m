From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rygel: remove lingering gtk3 build input
Date: Fri, 06 Dec 2024 16:21:54 +0000
Message-ID: <362484.patch.b586c9ea8da8@nixpkgs.nixlore.dev>
In-Reply-To: <362484@nixpkgs.nixlore.dev>
References: <362484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362484/commits/b586c9ea8da819513d1116ec860acb092a1a80cc
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/rygel/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index 2f90692003fc..5f53ab361ac9 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
       gupnp-dlna
       libgee
       libsoup_3
-      gtk3
       libmediaart
       pipewire
       libX11
