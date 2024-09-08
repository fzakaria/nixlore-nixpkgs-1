From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1oom: 1.10.1 -> 1.11
Date: Sun, 08 Sep 2024 04:27:48 +0000
Message-ID: <340437.patch.fde9ba189a94@nixpkgs.nixlore.dev>
In-Reply-To: <340437@nixpkgs.nixlore.dev>
References: <340437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340437/commits/fde9ba189a94df8a07a509da51723f1f12ff39e7
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/1oom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/1oom/default.nix b/pkgs/games/1oom/default.nix
index 9f7b23f4cac1..a89165993e67 100644
--- a/pkgs/games/1oom/default.nix
+++ b/pkgs/games/1oom/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "1oom";
-  version = "1.10.1";
+  version = "1.11";
 
   src = fetchFromGitHub {
     owner = "1oom-fork";
     repo = "1oom";
     rev = "refs/tags/v${version}";
-    hash = "sha256-M8UpdIOOMUMNY0e+Cxx/uoLBWKc2x7cv2d4VyLwcMng=";
+    hash = "sha256-xEHFuCOyuWmee6kgOc0WUk1iWWFqfFb42F7shGZmutQ=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
