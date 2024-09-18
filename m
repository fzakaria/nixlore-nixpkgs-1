From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/39] telegram-desktop: 5.6.1 -> 5.6.1-unstable to fix build with Qt 6.8
Date: Wed, 18 Sep 2024 12:11:31 +0000
Message-ID: <342783.patch.89d1ffad9c22@nixpkgs.nixlore.dev>
In-Reply-To: <342783@nixpkgs.nixlore.dev>
References: <342783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342783/commits/89d1ffad9c22fdb9795fb95760baf1b3babacf19
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f1e3fa49da3769b45289c6486831669aa8e0f8b)
---
 .../telegram/telegram-desktop/default.nix                   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 956ff36ab6dc..d9ab30121e44 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -63,14 +63,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop";
-  version = "5.6.1";
+  version = "5.6.1-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
-    rev = "v${finalAttrs.version}";
+    rev = "f2e0e481de5d379b9542f6ff9021fab5d409c1d4";
     fetchSubmodules = true;
-    hash = "sha256-MMXaNJ9uadThBghOObt4KNP73Wd2rCnJJXSHkwEKFxw=";
+    hash = "sha256-MmzSxC4tgoCgrG/IQAmpXGHNq+kiU/rSWeKn1f1uEg8=";
   };
 
   patches = [
