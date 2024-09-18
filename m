From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermariowar: 2023-unstable-2024-07-16 -> 2023-unstable-2024-09-17
Date: Wed, 18 Sep 2024 20:07:06 +0000
Message-ID: <342871.patch.5c9338240fc6@nixpkgs.nixlore.dev>
In-Reply-To: <342871@nixpkgs.nixlore.dev>
References: <342871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342871/commits/5c9338240fc6654462dd34195fca44dc3278847a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermariowar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
index dd813563ea60..4ebeef24ce7d 100644
--- a/pkgs/by-name/su/supermariowar/package.nix
+++ b/pkgs/by-name/su/supermariowar/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supermariowar";
-  version = "2023-unstable-2024-07-16";
+  version = "2023-unstable-2024-09-17";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "supermariowar";
-    rev = "0ba445f425d03a444b3814bcd5898590ef8845b9";
-    hash = "sha256-4a34m1f7LRA48RZwHLa2Sv3oeTakPZ3ezFv3rEuKmqM=";
+    rev = "6b8ff8c669ca31a116754d23b6ff65e42ac50733";
+    hash = "sha256-P0jV7G81thj0UJoYLd5+H5SjjaVu4goJxc9IkbzxJgs=";
     fetchSubmodules = true;
   };
 
