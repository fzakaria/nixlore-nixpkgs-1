From: "Daniel Wang" <i@tsubakidev.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump GDLauncher-Carbon to 2.0.24
Date: Sun, 16 Mar 2025 02:29:00 +0000
Message-ID: <390280.patch.e26a6039c9fe@nixpkgs.nixlore.dev>
In-Reply-To: <390280@nixpkgs.nixlore.dev>
References: <390280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390280/commits/e26a6039c9fe781454b24fdcb113f52d2296d50e
X-GitHub-Login: TsubakiDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdlauncher-carbon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index 2bf6074c25fb..800a799b40fc 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdlauncher-carbon";
-  version = "2.0.22";
+  version = "2.0.24";
 
   src = appimageTools.extract {
     inherit (finalAttrs) pname version;
     src = fetchurl {
       url = "https://cdn-raw.gdl.gg/launcher/GDLauncher__${finalAttrs.version}__linux__x64.AppImage";
-      hash = "sha256-b1d39cSuVJ17rx8vjlYlyIUvqkBbhCWXuq4Z96K1I3M=";
+      hash = "sha256-d5ZvWSLA/7mY0540TDLMW9qmEFA5xC6Zd83IWakOmGo=";
     };
   };
 
