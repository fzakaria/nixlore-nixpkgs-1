From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] telegram-desktop: 5.12.1 -> 5.12.3
Date: Thu, 13 Mar 2025 12:28:57 +0000
Message-ID: <389493.patch.7f3c986467cb@nixpkgs.nixlore.dev>
In-Reply-To: <389493@nixpkgs.nixlore.dev>
References: <389493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389493/commits/7f3c986467cb2ece63f9184dffea9a8cc3ce9a7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v5.12.1...v5.12.3

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v5.12.3
(cherry picked from commit c722c2c454ea75943e327b0d67477c5abb97abb9)
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index cb7d0dc0878a..0fecbe861422 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -46,14 +46,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "5.12.1";
+  version = "5.12.3";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-lqIRiV8mxsmhoty0sLp7xBKX4essL09ertFSd8rXBS4=";
+    hash = "sha256-foXIxFAE2a9AsHbqJKnqswW5EYSYu54DATKp//ixcVU=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
