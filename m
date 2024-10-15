From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: 5.6.1-unstable-2024-10-12 -> 5.6.2
Date: Tue, 15 Oct 2024 06:56:24 +0000
Message-ID: <348704.patch.764d8eaa80fb@nixpkgs.nixlore.dev>
In-Reply-To: <348704@nixpkgs.nixlore.dev>
References: <348704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348704/commits/764d8eaa80fbffba9746c674e37f168563ce4096
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/f2e0e481de5d379b9542f6ff9021fab5d409c1d4...v5.6.2

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v5.6.2
---
 .../instant-messengers/telegram/telegram-desktop/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 0c64345b1f44..8798a69f8bc6 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -63,7 +63,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop";
-  version = "5.6.1-unstable-2024-10-12";
+  version = "5.6.2";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
