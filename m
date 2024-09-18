From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] telegram-desktop: 5.6.1-unstable-2024-10-12 -> 5.6.2
Date: Wed, 18 Sep 2024 12:11:32 +0000
Message-ID: <342783.patch.6c0f34f9f93a@nixpkgs.nixlore.dev>
In-Reply-To: <342783@nixpkgs.nixlore.dev>
References: <342783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342783/commits/6c0f34f9f93a95b00e2465aa2e7f8d4b449cd4a7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/f2e0e481de5d379b9542f6ff9021fab5d409c1d4...v5.6.2

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v5.6.2
(cherry picked from commit 764d8eaa80fbffba9746c674e37f168563ce4096)
---
 .../instant-messengers/telegram/telegram-desktop/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index d9ab30121e44..9baba03d6b0f 100644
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
