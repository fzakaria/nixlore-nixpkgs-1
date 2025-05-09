From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvgm: 0-unstable-2025-04-06 -> 0-unstable-2025-05-03
Date: Fri, 09 May 2025 14:06:12 +0000
Message-ID: <405591.patch.0b9cefaddd15@nixpkgs.nixlore.dev>
In-Reply-To: <405591@nixpkgs.nixlore.dev>
References: <405591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405591/commits/0b9cefaddd15c5b60ca916d7eb8a206de998b217
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvgm/package.nix b/pkgs/by-name/li/libvgm/package.nix
index e5be42b677f3..33c0241dd862 100644
--- a/pkgs/by-name/li/libvgm/package.nix
+++ b/pkgs/by-name/li/libvgm/package.nix
@@ -38,13 +38,13 @@ assert enableTools -> enableAudio && enableEmulation && enableLibplayer;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvgm";
-  version = "0-unstable-2025-04-06";
+  version = "0-unstable-2025-05-03";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "libvgm";
-    rev = "0833b26bcda4fce9d870a22f2adb8e0cd525be22";
-    hash = "sha256-7LdC4DA2quLCBBRO71sFubch4AeFyEEeXdXq9A6OK0M=";
+    rev = "47581c5cf51748c8c948cfc1a8473e563529e9bb";
+    hash = "sha256-BJBQ/qAOZ2ykU2+zZ+FaGK2gK0R4Bu3+u3WmJVnjgMw=";
   };
 
   outputs = [
