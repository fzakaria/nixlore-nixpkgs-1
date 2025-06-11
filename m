From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fractal: set meta.homepage correctly
Date: Wed, 11 Jun 2025 18:27:59 +0000
Message-ID: <415912.patch.48d6ed970c04@nixpkgs.nixlore.dev>
In-Reply-To: <415912@nixpkgs.nixlore.dev>
References: <415912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415912/commits/48d6ed970c0481a0b75a096e2e165a2fb4f98d58
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fractal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 6f61d6172d59..af8963ff3b6f 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Matrix group messaging app";
-    homepage = "https://gitlab.gnome.org/GNOME/fractal";
+    homepage = "https://gitlab.gnome.org/World/fractal";
     changelog = "https://gitlab.gnome.org/World/fractal/-/releases/${version}";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.gnome ];
