From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.19.0-unstable-2024-12-31 -> 1.20.0-unstable-2025-01-30
Date: Mon, 03 Feb 2025 18:40:29 +0000
Message-ID: <379158.patch.f14a17ad4587@nixpkgs.nixlore.dev>
In-Reply-To: <379158@nixpkgs.nixlore.dev>
References: <379158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379158/commits/f14a17ad45870dbaca282396cfcafb5ef6c99f88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index 09a051c4bef7..5eb07305a93e 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.19.0-unstable-2024-12-31";
+  version = "1.20.0-unstable-2025-01-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "c4f1ec8bddba15e1b1a00a7e56c50cf0eca8b5c9";
-    hash = "sha256-iyLw7LhZIjPRQJaa6bS+HUctYDoVzD1sU8SUFtBnwnE=";
+    rev = "9afd2b8a9d16fc25c5a046122bc0d2b3c965980e";
+    hash = "sha256-PWwq9aNj0u+Dc9Q7lSRivER1Fd42H6u2auU/XLlg61k=";
   };
 
   makeFlags = [
