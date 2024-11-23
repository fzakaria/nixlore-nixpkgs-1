From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2024-09-29 -> 0-unstable-2024-10-28
Date: Sat, 23 Nov 2024 23:06:25 +0000
Message-ID: <358584.patch.4b848193dadd@nixpkgs.nixlore.dev>
In-Reply-To: <358584@nixpkgs.nixlore.dev>
References: <358584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358584/commits/4b848193daddaf3701c93a9b037f82ebfb507027
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 67ee8d878706..347de4913af7 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -77,13 +77,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2024-09-29";
+  version = "0-unstable-2024-10-28";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "0e942648c4f9b1fd89fee8ca91d6e9bd5e06344c";
-    hash = "sha256-gzIZwbTdGE0+uLScV/JfGW0ZxXIbnnSrYO1OxPS5Xz0=";
+    rev = "7f23d9d38630629e559e76073ec4dbe71733c225";
+    hash = "sha256-2AEQlt75nnVD8ZFpVUEvgxRV94NtWDK0R+zVd/ytXuU=";
     fetchSubmodules = true;
   };
 
