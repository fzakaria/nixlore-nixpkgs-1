From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rose-pine-gtk-theme: unstable-2022-09-01 -> 2.2.0
Date: Fri, 10 Jan 2025 15:46:25 +0000
Message-ID: <372689.patch.a71e0a7ee031@nixpkgs.nixlore.dev>
In-Reply-To: <372689@nixpkgs.nixlore.dev>
References: <372689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372689/commits/a71e0a7ee031b3c744307e766107b032cbb7b9a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rose-pine-gtk-theme: forgot to update hash

rose-pine-gtk-theme: oops rev not tag, hash no sha256
(cherry picked from commit a3f44971629638a648f1ba9d29c876f5c80babe2)
---
 pkgs/by-name/ro/rose-pine-gtk-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix b/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix
index 9a92d5f769ec..bdc2a459b3c2 100644
--- a/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix
+++ b/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "rose-pine-gtk-theme";
-  version = "unstable-2022-09-01";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "rose-pine";
     repo = "gtk";
-    rev = "7a4c40989fd42fd8d4a797f460c79fc4a085c304";
-    sha256 = "0q74wjyrsjyym770i3sqs071bvanwmm727xzv50wk6kzvpyqgi67";
+    tag = "v${version}";
+    hash = "sha256-vCWs+TOVURl18EdbJr5QAHfB+JX9lYJ3TPO6IklKeFE=";
   };
 
   buildInputs = [
