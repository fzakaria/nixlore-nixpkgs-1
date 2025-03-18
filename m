From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesheets: 0-unstable-2025-03-03 -> 0-unstable-2025-03-15
Date: Tue, 18 Mar 2025 21:05:40 +0000
Message-ID: <391083.patch.9e3b417817e1@nixpkgs.nixlore.dev>
In-Reply-To: <391083@nixpkgs.nixlore.dev>
References: <391083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391083/commits/9e3b417817e1c13d1f505debf3653edd9c0a2a81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treesheets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treesheets/package.nix b/pkgs/by-name/tr/treesheets/package.nix
index e08be9dd7609..12737b3e670d 100644
--- a/pkgs/by-name/tr/treesheets/package.nix
+++ b/pkgs/by-name/tr/treesheets/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "treesheets";
-  version = "0-unstable-2025-03-03";
+  version = "0-unstable-2025-03-15";
 
   src = fetchFromGitHub {
     owner = "aardappel";
     repo = "treesheets";
-    rev = "a09352dabf6c491eed411bca5e613ba58142debc";
-    hash = "sha256-3lO8bsdluj24EMikvSQ7qOciHmIlKVxR3GWAG/SfUFM=";
+    rev = "6240644205b963e3e1b1fd4d21762e209ef38c05";
+    hash = "sha256-sgzgqb1lirVVE1TKNarMgnn5altsSyNL/CQd+IBatPI=";
   };
 
   nativeBuildInputs = [
