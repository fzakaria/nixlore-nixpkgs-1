From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala-cli: 1.7.1 -> 1.8.0
Date: Thu, 08 May 2025 23:55:28 +0000
Message-ID: <405414.patch.86e082196fd3@nixpkgs.nixlore.dev>
In-Reply-To: <405414@nixpkgs.nixlore.dev>
References: <405414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405414/commits/86e082196fd3648c4708b5adb145492ac77c2579
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scala-cli/sources.json | 10 +++++-----
 pkgs/by-name/sc/scala-cli/update.nix   |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/scala-cli/sources.json b/pkgs/by-name/sc/scala-cli/sources.json
index 74be18f159b0..627553efc7f6 100644
--- a/pkgs/by-name/sc/scala-cli/sources.json
+++ b/pkgs/by-name/sc/scala-cli/sources.json
@@ -1,21 +1,21 @@
 {
-  "version": "1.7.1",
+  "version": "1.8.0",
   "assets": {
     "aarch64-darwin": {
       "asset": "scala-cli-aarch64-apple-darwin.gz",
-      "sha256": "0nmqcd8a7qhj8msdwjng0x33024gxwnfby6nw3p2fnm8gjs8y99b"
+      "sha256": "0q4di7f3kfkh8lbzgad1ra6zjgnqfnvjz3a9b6frxr7hcvb7nndw"
     },
     "aarch64-linux": {
       "asset": "scala-cli-aarch64-pc-linux.gz",
-      "sha256": "1ilnahpwrlknh41b7swq3vf4f5wnnpm1snfpi7g6cw9m7sq575m4"
+      "sha256": "0gx5v3q9hcmg17cgsi14k1jw112fflkwh31pzh8s8zi9ch3za7x9"
     },
     "x86_64-darwin": {
       "asset": "scala-cli-x86_64-apple-darwin.gz",
-      "sha256": "17krx8wqizgcac98scihgh34n7y9cd9prpfd6wr09n7xmhrw334b"
+      "sha256": "1s13nbdl242637a0hiwb1cmjqyxm02jgyhk97cj8z1aq8cmg8vnp"
     },
     "x86_64-linux": {
       "asset": "scala-cli-x86_64-pc-linux.gz",
-      "sha256": "0ck252q0wn6q4lv10ydz7w2fj0h33a8a1cf677qwy26d0ciy3ii2"
+      "sha256": "1k81g4kphqyd1xfsn1hih1smir191gp5r8smfxg4fk7lbwl509id"
     }
   }
 }
diff --git a/pkgs/by-name/sc/scala-cli/update.nix b/pkgs/by-name/sc/scala-cli/update.nix
index 80b34a4d9d1d..6fad7c96e307 100644
--- a/pkgs/by-name/sc/scala-cli/update.nix
+++ b/pkgs/by-name/sc/scala-cli/update.nix
@@ -35,7 +35,7 @@ writeShellScript "${pname}-update-script" ''
   fi
 
   nixpkgs=$(git rev-parse --show-toplevel)
-  sources_json="$nixpkgs/pkgs/development/tools/build-managers/scala-cli/sources.json"
+  sources_json="$nixpkgs/pkgs/by-name/sc/scala-cli/sources.json"
 
   platform_assets=()
 
