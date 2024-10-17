From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pavucontrol: 6.0 -> 6.1
Date: Thu, 17 Oct 2024 10:44:41 +0000
Message-ID: <349257.patch.a9c01cd24252@nixpkgs.nixlore.dev>
In-Reply-To: <349257@nixpkgs.nixlore.dev>
References: <349257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349257/commits/a9c01cd24252bdcba1b51251a0984eb653746f83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pavucontrol/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
index 027d3880bd9d..a7ca399e4946 100644
--- a/pkgs/applications/audio/pavucontrol/default.nix
+++ b/pkgs/applications/audio/pavucontrol/default.nix
@@ -7,7 +7,7 @@
   libpulseaudio,
   gtkmm4,
   libsigcxx,
-  # Since version 6.0, libcanberra is optional
+  # Since version 6.1, libcanberra is optional
   withLibcanberra ? true,
   libcanberra-gtk3,
   json-glib,
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pavucontrol";
-  version = "6.0";
+  version = "6.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "pulseaudio";
     repo = "pavucontrol";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-nxzFvD/KUevIJOw9jgcr0Hfvg7KiSOmTBfKN3jLu3Cg=";
+    hash = "sha256-cru4I+LljYKIpIr7gSolnuLuUIXgc8l+JUmPrme4+YA=";
   };
 
   buildInputs = [
