From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2pro: 0-unstable-2025-03-20 -> 0-unstable-2025-03-26
Date: Tue, 01 Apr 2025 10:05:30 +0000
Message-ID: <395133.patch.d52184c471ef@nixpkgs.nixlore.dev>
In-Reply-To: <395133@nixpkgs.nixlore.dev>
References: <395133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395133/commits/d52184c471ef437badca1b7dd8829c0019d517c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2pro/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
index c73d7a6e7d58..ad1372e45f98 100644
--- a/pkgs/by-name/q2/q2pro/package.nix
+++ b/pkgs/by-name/q2/q2pro/package.nix
@@ -30,18 +30,18 @@
 
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "q2pro";
-  version = "0-unstable-2025-03-20";
+  version = "0-unstable-2025-03-26";
 
   src = fetchFromGitHub {
     owner = "skullernet";
     repo = "q2pro";
-    rev = "ef4001c596344aea179fc673a07de53fc0ab6a9d";
-    hash = "sha256-PTNxh7UGKT1GZk8Rbub2l6EBLBy+n46AiS4BAyDALX8=";
+    rev = "7b63f040fdc37389ff4fde074aa24cecbc407f13";
+    hash = "sha256-qJvxMRsB7pkKZrM+zWxg+ftDkmABx+7qFA49VZdRFqY=";
   };
 
   # build date and rev number is displayed in the game's console
-  revCount = "3724"; # git rev-list --count ${src.rev}
-  SOURCE_DATE_EPOCH = "1742479264"; # git show -s --format=%ct ${src.rev}
+  revCount = "3732"; # git rev-list --count ${src.rev}
+  SOURCE_DATE_EPOCH = "1742939506"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs =
     [
