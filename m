From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-graph: unstable-23-01-14 -> 0.6.0
Date: Sat, 30 Nov 2024 05:32:56 +0000
Message-ID: <360308.patch.64a4e67f7550@nixpkgs.nixlore.dev>
In-Reply-To: <360308@nixpkgs.nixlore.dev>
References: <360308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360308/commits/64a4e67f75501d651c2ca139b63a3fb83dc9c75e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
(cherry picked from commit c0f23c4e5d54491c10f4504b66dee9c3dc36f495)
---
 pkgs/by-name/gi/git-graph/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index e801cb0e23bf..67a4a0305db9 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "git-graph";
-  version = "unstable-2023-01-14";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "mlange-42";
     repo = pname;
-    rev = "9bd54eb0aed6f108364bce9ad0bdff12077038fc";
-    hash = "sha256-tMM/mpt9yzZYSpnOGBuGLM0XTJiiyChfUrERMuyn3mQ=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xYUpLujePO1MS0c25UJX5rRdmPzkaFgF5zJonzQOJqM=";
   };
 
-  cargoHash = "sha256-ZLF/l2HnIbmkayWXhjYr01M6lGaGiK2UYyp654ncxgo=";
+  cargoHash = "sha256-y5tVjWj/LczblkL793878vzDG0Gtj3kIo2jZlRA6GJE=";
 
   meta = with lib; {
     description = "Command line tool to show clear git graphs arranged for your branching model";
