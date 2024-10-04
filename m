From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkquake: 1.31.1.1 -> 1.31.2
Date: Fri, 04 Oct 2024 02:57:11 +0000
Message-ID: <346306.patch.3f55b10115fa@nixpkgs.nixlore.dev>
In-Reply-To: <346306@nixpkgs.nixlore.dev>
References: <346306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346306/commits/3f55b10115faf5ca114e5d5b1aa0c0857b6e269f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index d4fdc41b4a32..10c647fb17aa 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vkquake";
-  version = "1.31.1.1";
+  version = "1.31.2";
 
   src = fetchFromGitHub {
     owner = "Novum";
     repo = "vkQuake";
     rev = version;
-    sha256 = "sha256-GSCH8U5N95I/gj5KIzAnpsU4i2xJuzXcccuKKAskk8Q=";
+    sha256 = "sha256-7JE1KBavZt8u55KpWMmQOJJuxlW99ICnaQI4MbTgGdw=";
   };
 
   nativeBuildInputs = [
