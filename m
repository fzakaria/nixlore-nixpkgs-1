From: "GovanifY" <me@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-builder: add missing icons to wrapper
Date: Sat, 11 Jan 2025 21:52:51 +0000
Message-ID: <373044.patch.434588a6db2a@nixpkgs.nixlore.dev>
In-Reply-To: <373044@nixpkgs.nixlore.dev>
References: <373044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373044/commits/434588a6db2a1498fe9001358fce864a79db7767
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-builder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-builder/package.nix b/pkgs/by-name/gn/gnome-builder/package.nix
index c36d51d1f996..eff3dc8ae526 100644
--- a/pkgs/by-name/gn/gnome-builder/package.nix
+++ b/pkgs/by-name/gn/gnome-builder/package.nix
@@ -142,6 +142,8 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       # For sysprof-agent
       --prefix PATH : "${sysprof}/bin"
+      # libpanel icons
+      --prefix XDG_DATA_DIRS : "${libpanel}/share"
     )
 
     # Ensure that all plugins get their interpreter paths fixed up.
