From: "Yury Bulka" <setthemfree@privacyrequired.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bespokesynth: 1.2.1 -> 1.3.0
Date: Wed, 25 Dec 2024 16:36:21 +0000
Message-ID: <368155.patch.84fc0446acec@nixpkgs.nixlore.dev>
In-Reply-To: <368155@nixpkgs.nixlore.dev>
References: <368155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368155/commits/84fc0446aceca23a10b33a4c37a0f5ec14204d65
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bespokesynth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index 8eb63539040c..4e894f182510 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -60,13 +60,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bespokesynth";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "BespokeSynth";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-vDvNm9sW9BfWloB0CA+JHTp/bfDWAP/T0hDXjoMZ3X4=";
+    hash = "sha256-ad8wdLos3jM0gRMpcfRKeaiUxJsPGqWd/7XeDz87ToQ=";
     fetchSubmodules = true;
   };
 
