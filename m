From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: 5.6.1 -> 5.6.1-unstable to fix build with Qt 6.8
Date: Tue, 08 Oct 2024 14:42:19 +0000
Message-ID: <347291.patch.5f1e3fa49da3@nixpkgs.nixlore.dev>
In-Reply-To: <347291@nixpkgs.nixlore.dev>
References: <347291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347291/commits/5f1e3fa49da3769b45289c6486831669aa8e0f8b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/default.nix                   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 88bd1f97cbb1..0c64345b1f44 100644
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
