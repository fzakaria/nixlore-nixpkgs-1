From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.20.7 -> 1.20.9
Date: Thu, 24 Apr 2025 21:45:19 +0000
Message-ID: <401567.patch.b0dbd352d250@nixpkgs.nixlore.dev>
In-Reply-To: <401567@nixpkgs.nixlore.dev>
References: <401567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401567/commits/b0dbd352d2509749caf1fdd25f58cfb6fca9a89d
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 66c9567b8ad6..9babd3729e7f 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.20.7";
+  version = "1.20.9";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-1SBJ4E3rQBFPSCgb2Z3knEO5Y+xyJE4kyJW4we75CWA=";
+    hash = "sha256-pia2Dv0FY28nkATOk60GqiAEnZmxgZvZfvkM8U/bZzU=";
   };
 
   nativeBuildInputs = [
