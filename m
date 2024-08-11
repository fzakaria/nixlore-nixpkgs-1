From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkquake: 1.31.0 -> 1.31.1.1
Date: Sun, 11 Aug 2024 04:46:09 +0000
Message-ID: <333841.patch.a0c83616e8e3@nixpkgs.nixlore.dev>
In-Reply-To: <333841@nixpkgs.nixlore.dev>
References: <333841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333841/commits/a0c83616e8e300a00bd5bd626bb0ee95b342238f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 2df8f1b83710..458927bfcc88 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vkquake";
-  version = "1.31.0";
+  version = "1.31.1.1";
 
   src = fetchFromGitHub {
     owner = "Novum";
     repo = "vkQuake";
     rev = version;
-    sha256 = "sha256-3xWwqN0EcwDMEhVxfLa0bMMClM+zELEFWzO/EJvPNs0=";
+    sha256 = "sha256-GSCH8U5N95I/gj5KIzAnpsU4i2xJuzXcccuKKAskk8Q=";
   };
 
   nativeBuildInputs = [
