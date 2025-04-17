From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio-module-xrdp: 0.7 -> 0.8
Date: Thu, 17 Apr 2025 21:53:47 +0000
Message-ID: <399604.patch.d38afb7947c5@nixpkgs.nixlore.dev>
In-Reply-To: <399604@nixpkgs.nixlore.dev>
References: <399604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399604/commits/d38afb7947c5587c80c6d240e2c2d603e7a4db89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
index ceec2b35af4c..c25bb4d5bbb3 100644
--- a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pulseaudio-module-xrdp";
-  version = "0.7";
+  version = "0.8";
 
   src = fetchFromGitHub {
     owner = "neutrinolabs";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-GT0kBfq6KvuiX30B9JzCiUxgSm9E6IhdJuQKKKprDCE=";
+    hash = "sha256-R1ZPifEjlueTJma6a0UiGdiNwTSa5+HnW4w9qGrauxE=";
   };
 
   preConfigure = ''
