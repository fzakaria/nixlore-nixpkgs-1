From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.screensaver-asteroids: 22.0.2 -> 21.0.2
Date: Fri, 11 Jul 2025 20:38:45 +0000
Message-ID: <424417.patch.11664c6ec58e@nixpkgs.nixlore.dev>
In-Reply-To: <424417@nixpkgs.nixlore.dev>
References: <424417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424417/commits/11664c6ec58e7b236a11b83363a7371016bd541f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tag contains the kodi release name and the combination of
22.0.2-Omega doesn't exist. The right version to use is 21.0.2-Omega,
thus downgrading.
---
 .../video/kodi/addons/screensaver-asteroids/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/screensaver-asteroids/default.nix b/pkgs/applications/video/kodi/addons/screensaver-asteroids/default.nix
index 4b0b976b8415..70237c40d1f1 100644
--- a/pkgs/applications/video/kodi/addons/screensaver-asteroids/default.nix
+++ b/pkgs/applications/video/kodi/addons/screensaver-asteroids/default.nix
@@ -10,13 +10,13 @@
 buildKodiBinaryAddon rec {
   pname = "screensaver-asteroids";
   namespace = "screensaver.asteroids";
-  version = "22.0.2";
+  version = "21.0.2";
 
   src = fetchFromGitHub {
     owner = "xbmc";
     repo = namespace;
     rev = "${version}-${rel}";
-    hash = "sha256-Ri9dgdhJbHybdUkZeRE7X7SQMaV2JZCm7znAyDEa470=";
+    hash = "sha256-cepo7amJn6y1J9hVSt35VgOz/ixT7l/UfjtmHOajBrw=";
   };
 
   extraNativeBuildInputs = [ pkg-config ];
