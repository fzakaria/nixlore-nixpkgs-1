From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesheets: 0-unstable-2024-06-29 -> 0-unstable-2024-08-25
Date: Sun, 14 Jul 2024 13:46:23 +0000
Message-ID: <327111.patch.9e7fcb7e19f0@nixpkgs.nixlore.dev>
In-Reply-To: <327111@nixpkgs.nixlore.dev>
References: <327111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327111/commits/9e7fcb7e19f09729ca790f4f1431c6d9c4f4d95e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/treesheets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/treesheets/default.nix b/pkgs/applications/office/treesheets/default.nix
index 3667414e9296..d068f7d7d19f 100644
--- a/pkgs/applications/office/treesheets/default.nix
+++ b/pkgs/applications/office/treesheets/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "treesheets";
-  version = "0-unstable-2024-06-29";
+  version = "0-unstable-2024-08-25";
 
   src = fetchFromGitHub {
     owner = "aardappel";
     repo = "treesheets";
-    rev = "0d3eff693f23929e8b53317b08df9da2d610994f";
-    hash = "sha256-c5HMxFxDD439kKguW8Mwkjmnavh2MSSiODTgrnZcbjo=";
+    rev = "89a03e5db0c083f1c8cd422d615a3340e69856b4";
+    hash = "sha256-p780EW/62xf4vf7Lvi5mB8fiQt91Iqi1tNTLC5iyRtE=";
   };
 
   nativeBuildInputs = [
