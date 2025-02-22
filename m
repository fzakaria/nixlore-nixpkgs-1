From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-replay-source: 1.6.13-unstable-2024-02-03 -> 1.8.0
Date: Sat, 22 Feb 2025 14:55:44 +0000
Message-ID: <384264.patch.aa0845b19e55@nixpkgs.nixlore.dev>
In-Reply-To: <384264@nixpkgs.nixlore.dev>
References: <384264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384264/commits/aa0845b19e5540a0c853f80ad443e4d9f0464611
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-replay-source.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
index 63bcb70e5d58..a25728059ba7 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-replay-source";
-  version = "1.6.13-unstable-2024-02-03";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-replay-source";
-    rev = "6590fde1c8e4f8c733016646a8165d52e28d094b";
-    hash = "sha256-foIzWNlU72FWXZVWR8TEiqJJMfl1vWYDTyhV6thYJbA=";
+    tag = finalAttrs.version;
+    hash = "sha256-0IBH4Wb4dbbwqu7DsMb/pfnA8dYRbsW7cBW2XTjQK0U=";
   };
 
   nativeBuildInputs = [ cmake ];
