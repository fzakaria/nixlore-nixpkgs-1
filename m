From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fractal: set meta.homepage correctly
Date: Fri, 13 Jun 2025 13:12:32 +0000
Message-ID: <416445.patch.032672af933c@nixpkgs.nixlore.dev>
In-Reply-To: <416445@nixpkgs.nixlore.dev>
References: <416445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416445/commits/032672af933c3570e0b5056c2c39fe9c7e350c54
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48d6ed970c0481a0b75a096e2e165a2fb4f98d58)
---
 pkgs/by-name/fr/fractal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 93f8c9741d32..1d3083aabb90 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Matrix group messaging app";
-    homepage = "https://gitlab.gnome.org/GNOME/fractal";
+    homepage = "https://gitlab.gnome.org/World/fractal";
     changelog = "https://gitlab.gnome.org/World/fractal/-/releases/${version}";
     license = licenses.gpl3Plus;
     teams = [ teams.gnome ];
