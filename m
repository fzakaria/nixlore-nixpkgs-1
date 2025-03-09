From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blend2d: 0.10 -> 0.11.5
Date: Sun, 09 Mar 2025 19:53:48 +0000
Message-ID: <388517.patch.b350165506a6@nixpkgs.nixlore.dev>
In-Reply-To: <388517@nixpkgs.nixlore.dev>
References: <388517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388517/commits/b350165506a6ad441430b8b38264d5d1b06390ed
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blend2d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blend2d/package.nix b/pkgs/by-name/bl/blend2d/package.nix
index dd5867950e9c..1220dc4fc61f 100644
--- a/pkgs/by-name/bl/blend2d/package.nix
+++ b/pkgs/by-name/bl/blend2d/package.nix
@@ -11,13 +11,13 @@ stdenv.mkDerivation {
   # Note: this is an outdated version for pdf4qt, but vcpkg also uses it
   # See 'Commit Hashes' in https://blend2d.com/download.html for newest
   # If the newest version is needed, we can rename this package.
-  version = "0.10";
+  version = "0.11.5";
 
   src = fetchFromGitHub {
     owner = "blend2d";
     repo = "blend2d";
-    rev = "452d549751188b04367b5af46c040cb737f5f76c";
-    hash = "sha256-LDhnXsp/V1A3YqVyjBVaL7/V6Nhts/1E9hRhl2P293o=";
+    rev = "7eb92c2946fb35c23c09dbdc6e98d835679d7f82";
+    hash = "sha256-PvuRP0BP/Ri1JokWBhw7S1Q0P38+rdyUp+p8MdFVLvI=";
   };
 
   outputs = [
