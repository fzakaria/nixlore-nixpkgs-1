From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emilua: 0.5.1 -> 0.6.0
Date: Tue, 09 Jan 2024 19:03:47 +0000
Message-ID: <279880.patch.390083deabb2@nixpkgs.nixlore.dev>
In-Reply-To: <279880@nixpkgs.nixlore.dev>
References: <279880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279880/commits/390083deabb20bc9f1f7101a59b4cb1a9db5dbb7
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index bd01b4cadc97..c44621d661b1 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -76,9 +76,9 @@ stdenv.mkDerivation rec {
   };
 
   mesonFlags = [
-	  (lib.mesonBool "enable_file_io" true)
-	  (lib.mesonBool "enable_io_uring" true)
-	  (lib.mesonBool "enable_tests" true)
+    (lib.mesonBool "enable_file_io" true)
+    (lib.mesonBool "enable_io_uring" true)
+    (lib.mesonBool "enable_tests" true)
     (lib.mesonBool "enable_manpages" true)
     (lib.mesonOption "version_suffix" "-nixpkgs1")
   ];
