From: "Christian Bergschneider" <christian.bergschneider@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprnotify: 0.7.0 -> 0.8.0
Date: Mon, 30 Sep 2024 10:49:54 +0000
Message-ID: <345485.patch.b4857bb6e1c6@nixpkgs.nixlore.dev>
In-Reply-To: <345485@nixpkgs.nixlore.dev>
References: <345485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345485/commits/b4857bb6e1c6570dc68f5cd91b6c51d6551426c2
X-GitHub-Login: Bloeckchengrafik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprnotify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprnotify/package.nix b/pkgs/by-name/hy/hyprnotify/package.nix
index 3289d6fd0cac..1be9b8b114cf 100644
--- a/pkgs/by-name/hy/hyprnotify/package.nix
+++ b/pkgs/by-name/hy/hyprnotify/package.nix
@@ -8,20 +8,20 @@
 
 buildGoModule rec {
   pname = "hyprnotify";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "codelif";
     repo = "hyprnotify";
     rev = "v${version}";
-    hash = "sha256-dL+W+iMwRNw9042bs2XUFPMCCqIvDENXOMzhcLh+RL4=";
+    hash = "sha256-+vBOHXaCWEoQ/Lk9VwP55XqlhSzSS9hoVg4FQOj8dIU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ alsa-lib ];
 
-  vendorHash = "sha256-AZDtaiSNq7em876Q9f+YeDxboqVwA8IE9dDM6zggFXs=";
+  vendorHash = "sha256-2BuWJ57jELtfj7SGr+dLdC2KFc5sD2bC8MgjUHaIXUs=";
 
   meta = {
     description = "DBus Implementation of Freedesktop Notification spec for 'hyprctl notify'";
