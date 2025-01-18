From: "Alexandre Abreu" <up201800168@up.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vintagestory: 1.19.8 -> 1.20.0
Date: Sat, 18 Jan 2025 11:51:25 +0000
Message-ID: <374786.patch.b2a497b826b3@nixpkgs.nixlore.dev>
In-Reply-To: <374786@nixpkgs.nixlore.dev>
References: <374786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374786/commits/b2a497b826b3bee56ad60963a2e80fbb7f009b12
X-GitHub-Login: xbreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 361550405f88..35dc60bc6974 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.19.8";
+  version = "1.20.0";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-R6J+ACYDQpOzJZFBizsQGOexR7lMyeoZqz9TnWxfwyM=";
+    sha256 = "1dim5kx3n05ngh00ks7cyjk1a1w31k6cwfvbx9nm2vhgn64n75r0";
   };
 
   nativeBuildInputs = [
