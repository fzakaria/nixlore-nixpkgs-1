From: "Alexandre Girard Davila" <git@alexgirard.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quake3e: 2022-04-01-dev -> 2024-09-02-dev
Date: Mon, 02 Sep 2024 02:57:27 +0000
Message-ID: <338927.patch.7516e662d2df@nixpkgs.nixlore.dev>
In-Reply-To: <338927@nixpkgs.nixlore.dev>
References: <338927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338927/commits/7516e662d2df6ee038fdeac513527b93e969193d
X-GitHub-Login: alx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/quake3e/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/quake3/quake3e/default.nix b/pkgs/games/quake3/quake3e/default.nix
index 81dd202dc543..8bf6ed19ab0f 100644
--- a/pkgs/games/quake3/quake3e/default.nix
+++ b/pkgs/games/quake3/quake3e/default.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "Quake3e";
-  version = "2022-04-01-dev";
+  version = "2024-09-02-dev";
 
   src = fetchFromGitHub {
     owner = "ec-";
     repo = pname;
-    rev = "c6cec00b858aa5955eb1d6eb65b9bfd41fd869cb";
-    sha256 = "0qd13fndbhgkkmhxbprpzmj2l2v9ihacxagpdqi9sg9nrzvahr9h";
+    rev = "b6e7ce4f78711e1c9d2924044a9a9d8a9db7020f";
+    sha256 = "sha256-tQgrHiP+QhBzcUnHRwzaDe38Th0uDt450fra8O3Vjqc=";
   };
 
   nativeBuildInputs = [ makeWrapper copyDesktopItems ];
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
     description = "Improved Quake III Arena engine";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ pmiddend ];
+    maintainers = with maintainers; [ pmiddend alx ];
   };
 }
