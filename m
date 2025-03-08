From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxx-rebirth: 0.60.0-beta2-unstable-2025-01-12 -> 0.60.0-beta2-unstable-2025-03-01
Date: Sat, 08 Mar 2025 05:26:01 +0000
Message-ID: <388130.patch.4013bf675cab@nixpkgs.nixlore.dev>
In-Reply-To: <388130@nixpkgs.nixlore.dev>
References: <388130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388130/commits/4013bf675cab314c7cd06db74b2f3e60d6161b85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dxx-rebirth/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/dxx-rebirth/default.nix b/pkgs/games/dxx-rebirth/default.nix
index c184f715c5bf..de079e1a6702 100644
--- a/pkgs/games/dxx-rebirth/default.nix
+++ b/pkgs/games/dxx-rebirth/default.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "dxx-rebirth";
-  version = "0.60.0-beta2-unstable-2025-01-12";
+  version = "0.60.0-beta2-unstable-2025-03-01";
 
   src = fetchFromGitHub {
     owner = "dxx-rebirth";
     repo = "dxx-rebirth";
-    rev = "f3a2afc43880899d570d97bf4e3392f325870116";
-    hash = "sha256-GH3mRsBa+xZpbPGSNPgZcx8JNsSihkRMtmJ7GmlAbpg=";
+    rev = "d96665375a8bd273dcc0d0b21c87249861b0e00f";
+    hash = "sha256-HoGRpqfgPh7nBYbX5ZGETgNNKtDs22IarVzvSTWLi58=";
   };
 
   nativeBuildInputs = [
