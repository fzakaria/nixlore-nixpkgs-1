From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merge-ut-dictionaries: 0-unstable-2024-09-09 -> 0-unstable-2024-10-13
Date: Mon, 21 Oct 2024 08:46:36 +0000
Message-ID: <350189.patch.7214c817dd76@nixpkgs.nixlore.dev>
In-Reply-To: <350189@nixpkgs.nixlore.dev>
References: <350189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350189/commits/7214c817dd7692aefc29dcafff57b84615f738fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merge-ut-dictionaries/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
index ebe05f2fd1fd..130a89016a48 100644
--- a/pkgs/by-name/me/merge-ut-dictionaries/package.nix
+++ b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
@@ -24,13 +24,13 @@ assert lib.assertMsg (dictionaries != [ ]) "merge-ut-dictionaries needs at least
 
 stdenvNoCC.mkDerivation {
   pname = "merge-ut-dictionaries";
-  version = "0-unstable-2024-09-09";
+  version = "0-unstable-2024-10-13";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "merge-ut-dictionaries";
-    rev = "35dfcca5c8657f2bf78bc000baa349c322ecb771";
-    hash = "sha256-s6m430nXrG5v6iA+Fp2CKDPfFoAZirw/c3WahLrsaL4=";
+    rev = "4e08ad0bc0e493a35e9408edf963a3e77257b4cf";
+    hash = "sha256-o+4a2FdMfKnCrZ7b+gbVwCBxs72M0QY4C8EnNyBZqXU=";
   };
 
   nativeBuildInputs = [ python3 ];
