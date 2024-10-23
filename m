From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dqlite: 1.16.7 -> 1.17.0
Date: Wed, 23 Oct 2024 02:04:05 +0000
Message-ID: <350603.patch.e9345fee2d4c@nixpkgs.nixlore.dev>
In-Reply-To: <350603@nixpkgs.nixlore.dev>
References: <350603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350603/commits/e9345fee2d4c7d3fa3882b395adf2a96c2601c1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/dqlite/default.nix b/pkgs/development/libraries/dqlite/default.nix
index 4ef75a9ee469..96d1c404905d 100644
--- a/pkgs/development/libraries/dqlite/default.nix
+++ b/pkgs/development/libraries/dqlite/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dqlite";
-  version = "1.16.7";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-XQvJO4sFKRKDVdtoXP2Ue80otDC0Ry6EB1Z0shetuhw=";
+    hash = "sha256-B6m4+6qXHl6DV308ZLK0kn7LxGZItkAKVrCHRBvI8AE=";
   };
 
   nativeBuildInputs = [ autoreconfHook file pkg-config ];
