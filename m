From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] gpx-viewer: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:44 +0000
Message-ID: <600997.patch.8197895896c2@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/8197895896c2d7be29ab9ac2fc5fdf67cdc55a4e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpx-viewer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpx-viewer/package.nix b/pkgs/by-name/gp/gpx-viewer/package.nix
index a9e745ccd49e..6513985eefe2 100644
--- a/pkgs/by-name/gp/gpx-viewer/package.nix
+++ b/pkgs/by-name/gp/gpx-viewer/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
