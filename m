From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libinput: 1.26.2 -> 1.27.0
Date: Sun, 24 Nov 2024 06:25:58 +0000
Message-ID: <358633.patch.e01fa430c2b7@nixpkgs.nixlore.dev>
In-Reply-To: <358633@nixpkgs.nixlore.dev>
References: <358633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358633/commits/e01fa430c2b703f863fe0cee5d1e530280bdd4aa
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.freedesktop.org/archives/wayland-devel/2024-November/043860.html
---
 pkgs/development/libraries/libinput/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index bc8977c70882..36e232ee0d0d 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -46,7 +46,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libinput";
-  version = "1.26.2";
+  version = "1.27.0";
 
   outputs = [ "bin" "out" "dev" ];
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     owner = "libinput";
     repo = "libinput";
     rev = version;
-    hash = "sha256-Ly832W2U38JuXiqvt6e7u3APynrmwi4Ns98bBdTBnP8=";
+    hash = "sha256-aeCMZnH4RPvaV4+1kqeOSqIj1ViUlaryEXQAo8KaOQE=";
   };
 
   patches = [
