From: "Ahsan Moin" <123082059+ahmoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-gstreamer: 0.4.0 -> 0.4.1
Date: Mon, 19 Aug 2024 20:11:35 +0000
Message-ID: <335897.patch.bfc7cb8740c1@nixpkgs.nixlore.dev>
In-Reply-To: <335897@nixpkgs.nixlore.dev>
References: <335897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335897/commits/bfc7cb8740c1c8f62417b9f1246600d45184c0b5
X-GitHub-Login: ahmoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
index d6341eba5342..64d8967c9769 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-gstreamer";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "fzwoch";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-C4yee7hzkSOjIeaacLaTGPzZ1qYdYtHK5a3m9gz2pPI=";
+    hash = "sha256-23LyxN1Vgo19uA7rDdfZXcmfhG410RfMYGbofbhObBE=";
   };
 
   nativeBuildInputs = [ pkg-config meson ninja ];
