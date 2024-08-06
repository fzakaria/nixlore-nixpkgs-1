From: "myclevorname" <140354451+myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spasm-ng: unstable-2020-08-03 -> unstable-2022-07-03
Date: Tue, 06 Aug 2024 22:10:13 +0000
Message-ID: <332844.patch.60e705e365e7@nixpkgs.nixlore.dev>
In-Reply-To: <332844@nixpkgs.nixlore.dev>
References: <332844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332844/commits/60e705e365e79123f9738d4b11b7c4c8a6aed693
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/spasm-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/spasm-ng/default.nix b/pkgs/development/compilers/spasm-ng/default.nix
index 9045710dc770..574c4927e876 100644
--- a/pkgs/development/compilers/spasm-ng/default.nix
+++ b/pkgs/development/compilers/spasm-ng/default.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "alberthdev";
     repo = "spasm-ng";
-    rev = "221898beff2442f459b80ab89c8e1035db97868e";
-    sha256 = "0xspxmp2fir604b4xsk4hi1gjv61rnq2ypppr7cj981jlhicmvjj";
+    rev = "5f0786d38f064835be674d4b7df42969967bb73c";
+    sha256 = "sha256-j7Z3oI+J0wZF4EG5OMMjuDe2o69KKGuJvfyHNPTLrXM=";
   };
 
   nativeBuildInputs = [ gcc ];
