From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-alt-cannadic: 0-unstable-2024-07-28 -> 0-unstable-2024-10-13
Date: Mon, 21 Oct 2024 07:24:07 +0000
Message-ID: <350168.patch.1276b88d5c57@nixpkgs.nixlore.dev>
In-Reply-To: <350168@nixpkgs.nixlore.dev>
References: <350168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350168/commits/1276b88d5c577097e8972f69816fc39ed090737c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix b/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix
index 40295db08ce5..1eccf58c8330 100644
--- a/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-alt-cannadic/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-alt-cannadic";
-  version = "0-unstable-2024-07-28";
+  version = "0-unstable-2024-10-13";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-alt-cannadic";
-    rev = "50fee0397b87fe508f9edd45bac56f5290d8ce66";
-    hash = "sha256-KKUj3d9yR2kTTTFbroZQs+OZR4KUyAUYE/X3z9/vQvM=";
+    rev = "7f70e48a63735c781b6453977628e594bdd50d89";
+    hash = "sha256-R7qU2YNdeojuu4VTxH+M5Bvf8XAEvK6N8jPNz9MQqvU=";
   };
 
   installPhase = ''
