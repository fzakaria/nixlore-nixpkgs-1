From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libproxy: 0.5.9 -> 0.5.10
Date: Fri, 04 Jul 2025 17:11:32 +0000
Message-ID: <422469.patch.2a87e0c41583@nixpkgs.nixlore.dev>
In-Reply-To: <422469@nixpkgs.nixlore.dev>
References: <422469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422469/commits/2a87e0c41583c4570913cc7e1ac50db7fba66e93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libproxy/hardcode-gsettings.patch | 6 +++---
 pkgs/by-name/li/libproxy/package.nix              | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libproxy/hardcode-gsettings.patch b/pkgs/by-name/li/libproxy/hardcode-gsettings.patch
index 6f4b3ec0e031..f3c8f3c61e8b 100644
--- a/pkgs/by-name/li/libproxy/hardcode-gsettings.patch
+++ b/pkgs/by-name/li/libproxy/hardcode-gsettings.patch
@@ -1,8 +1,8 @@
 diff --git a/src/backend/plugins/config-gnome/config-gnome.c b/src/backend/plugins/config-gnome/config-gnome.c
-index 52e812e..a1141c5 100644
+index 6d9bc65..7566c6d 100644
 --- a/src/backend/plugins/config-gnome/config-gnome.c
 +++ b/src/backend/plugins/config-gnome/config-gnome.c
-@@ -83,11 +83,60 @@ px_config_gnome_init (PxConfigGnome *self)
+@@ -85,11 +85,60 @@ px_config_gnome_init (PxConfigGnome *self)
    if (!self->available)
      return;
  
@@ -69,7 +69,7 @@ index 52e812e..a1141c5 100644
  
  static void
 diff --git a/tests/config-gnome-test.c b/tests/config-gnome-test.c
-index 677a3e9..a28d277 100644
+index 315ef1b..1ede670 100644
 --- a/tests/config-gnome-test.c
 +++ b/tests/config-gnome-test.c
 @@ -60,11 +60,60 @@ static void
diff --git a/pkgs/by-name/li/libproxy/package.nix b/pkgs/by-name/li/libproxy/package.nix
index 191a7d484d69..c7e21652f244 100644
--- a/pkgs/by-name/li/libproxy/package.nix
+++ b/pkgs/by-name/li/libproxy/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libproxy";
-  version = "0.5.9";
+  version = "0.5.10";
 
   outputs =
     [
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libproxy";
     repo = "libproxy";
     rev = finalAttrs.version;
-    hash = "sha256-Z70TjLk5zulyYMAK+uMDhpsdvLa6m25pY8jahUA6ASE=";
+    hash = "sha256-40GcyH4Oe9xQh9kXe8HohigtCGmIgqFmSV6/j9yolV4=";
   };
 
   patches =
