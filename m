From: "Alexandre Abreu" <git@abreu.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.20.6 -> 1.20.7
Date: Mon, 14 Apr 2025 17:36:47 +0000
Message-ID: <398627.patch.d3b99e1a6b85@nixpkgs.nixlore.dev>
In-Reply-To: <398627@nixpkgs.nixlore.dev>
References: <398627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398627/commits/d3b99e1a6b851d820ef2feeaf7a643a1f9353bb8
X-GitHub-Login: xbreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 17ba8a23d8ad..66c9567b8ad6 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.20.6";
+  version = "1.20.7";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-/4ITVd/vdQaM9uWgpp1//XF2W+HgEBKkZlGvW2csECk=";
+    hash = "sha256-1SBJ4E3rQBFPSCgb2Z3knEO5Y+xyJE4kyJW4we75CWA=";
   };
 
   nativeBuildInputs = [
