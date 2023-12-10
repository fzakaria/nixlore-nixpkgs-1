From: "willswats" <willswats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshade: 0.12.1 -> 3.0.1
Date: Sun, 10 Dec 2023 11:54:35 +0000
Message-ID: <273328.patch.fa5d0914eb77@nixpkgs.nixlore.dev>
In-Reply-To: <273328@nixpkgs.nixlore.dev>
References: <273328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273328/commits/fa5d0914eb77d00d0d9189e10c6fa4d6a46fae0a
X-GitHub-Login: willswats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/window-managers/hyprwm/hyprshade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
index ea24741ba516..1340f4f15317 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "hyprshade";
-  version = "0.12.1";
+  version = "3.0.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "loqusion";
     repo = "hyprshade";
     rev = "refs/tags/${version}";
-    hash = "sha256-xcFX1YApwEN40jPgRT0H/7SiODxXGYVTPUkSZ8OFIWs=";
+    hash = "sha256-f2N2sNydKOVko/xK3dMzFEgrdQmXqnhJiqU7On7zFQc=";
   };
 
   nativeBuildInputs = [
