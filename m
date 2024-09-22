From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merge-ut-dictionaries: 0-unstable-2024-08-28 -> 0-unstable-2024-09-09
Date: Sun, 22 Sep 2024 08:42:13 +0000
Message-ID: <343672.patch.b9c8f97f7d74@nixpkgs.nixlore.dev>
In-Reply-To: <343672@nixpkgs.nixlore.dev>
References: <343672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343672/commits/b9c8f97f7d7413160c08d1785f81aab1b47d2f88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merge-ut-dictionaries/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
index 198cdb27e9ce..ebe05f2fd1fd 100644
--- a/pkgs/by-name/me/merge-ut-dictionaries/package.nix
+++ b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
@@ -24,13 +24,13 @@ assert lib.assertMsg (dictionaries != [ ]) "merge-ut-dictionaries needs at least
 
 stdenvNoCC.mkDerivation {
   pname = "merge-ut-dictionaries";
-  version = "0-unstable-2024-08-28";
+  version = "0-unstable-2024-09-09";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "merge-ut-dictionaries";
-    rev = "9cacaadfc4a199914726687ad6545bfd7152c001";
-    hash = "sha256-AdcwXl+33pyN8Q95EDNwMps3ObCzys8nicege6yeRk8=";
+    rev = "35dfcca5c8657f2bf78bc000baa349c322ecb771";
+    hash = "sha256-s6m430nXrG5v6iA+Fp2CKDPfFoAZirw/c3WahLrsaL4=";
   };
 
   nativeBuildInputs = [ python3 ];
