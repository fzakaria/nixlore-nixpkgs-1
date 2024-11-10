From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-command-time: 2018-04-30 -> 2020-11-15
Date: Sun, 10 Nov 2024 20:52:42 +0000
Message-ID: <355065.patch.5281d7e6fd5e@nixpkgs.nixlore.dev>
In-Reply-To: <355065@nixpkgs.nixlore.dev>
References: <355065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355065/commits/5281d7e6fd5ee3229a0aa1bb75785fbfa11c372c
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-command-time/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-command-time/package.nix b/pkgs/by-name/zs/zsh-command-time/package.nix
index c10b67c2b3de..cfdb48104a5b 100644
--- a/pkgs/by-name/zs/zsh-command-time/package.nix
+++ b/pkgs/by-name/zs/zsh-command-time/package.nix
@@ -9,14 +9,14 @@
 #   '';
 
 stdenv.mkDerivation {
-  version = "2018-04-30";
+  version = "2020-11-15";
   pname = "zsh-command-time";
 
   src = fetchFromGitHub {
     owner = "popstas";
     repo = "zsh-command-time";
-    rev = "afb4a4c9ae7ce64ca9d4f334a79a25e46daad0aa";
-    sha256 = "1bvyjgz6bhgg1nwr56r50p6fblgah6yiql55pgm5abnn2h876fjq";
+    rev = "803d26eef526bff1494d1a584e46a6e08d25d918";
+    hash = "sha256-ndHVFcz+XmUW0zwFq7pBXygdRKyPLjDZNmTelhd5bv8=";
   };
 
   strictDeps = true;
@@ -31,5 +31,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/popstas/zsh-command-time";
     license = licenses.mit;
     platforms = platforms.unix;
+    maintainers = with maintainers; [ lassulus ];
   };
 }
