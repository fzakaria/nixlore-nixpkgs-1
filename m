From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _1oom: 1.8.1 -> 1.10.1
Date: Fri, 26 Jul 2024 00:32:24 +0000
Message-ID: <330041.patch.f9a16f2beeee@nixpkgs.nixlore.dev>
In-Reply-To: <330041@nixpkgs.nixlore.dev>
References: <330041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330041/commits/f9a16f2beeee07a0fc5c4a07fe8832d94d5b7e7f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/1oom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/1oom/default.nix b/pkgs/games/1oom/default.nix
index 487a08f75297..f8247fb9b311 100644
--- a/pkgs/games/1oom/default.nix
+++ b/pkgs/games/1oom/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "1oom";
-  version = "1.8.1";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "1oom-fork";
     repo = "1oom";
-    rev = "refs/tags/f${version}";
-    hash = "sha256-sBVcPR4+MDjyOLgrB4VcVy0cDyyG5MVY9vNhWwqAhBA=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-M8UpdIOOMUMNY0e+Cxx/uoLBWKc2x7cv2d4VyLwcMng=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
