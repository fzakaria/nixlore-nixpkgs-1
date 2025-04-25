From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-podcasts: 0.7.2 -> 25.2
Date: Fri, 25 Apr 2025 03:05:02 +0000
Message-ID: <401618.patch.7a09a5a0b544@nixpkgs.nixlore.dev>
In-Reply-To: <401618@nixpkgs.nixlore.dev>
References: <401618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401618/commits/7a09a5a0b544746257e1ec525fc830acd16588a3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/podcasts/-/compare/0.7.2..25.2

Changelog: https://gitlab.gnome.org/World/podcasts/-/releases/25.2
---
 pkgs/by-name/gn/gnome-podcasts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-podcasts/package.nix b/pkgs/by-name/gn/gnome-podcasts/package.nix
index d5927edfe385..e639c9bf30b4 100644
--- a/pkgs/by-name/gn/gnome-podcasts/package.nix
+++ b/pkgs/by-name/gn/gnome-podcasts/package.nix
@@ -25,19 +25,19 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-podcasts";
-  version = "0.7.2";
+  version = "25.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "podcasts";
     rev = version;
-    hash = "sha256-xPB1ieOgnHe2R5ORK0Hl61V+iDZ7WsJEnsAJGZvQUVI=";
+    hash = "sha256-pVGut7kmwybPrR7ZaXPoDx03FOYeZSvchXl++2cdPck=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-Nzfsr1OFw7DnxrNol00BI9WIe1Tau3z/R4zdF0PaBOk=";
+    hash = "sha256-HKU4rd5OzxhYcN6QKiTVj+NnkdyG8T+D6X1txznZ/xM=";
   };
 
   nativeBuildInputs = [
