From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] telegram-desktop: 5.12.0 -> 5.12.1
Date: Thu, 20 Mar 2025 00:07:01 +0000
Message-ID: <391408.patch.2ee9be5347fb@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/2ee9be5347fbd424d80fc26f02119ed78d5aa13d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v5.12.0...v5.12.1

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v5.12.1
(cherry picked from commit 76b1b472f57c1315bde8405760535e26d46bbae2)
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index e801d1c4ec91..cb7d0dc0878a 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -46,14 +46,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "5.12.0";
+  version = "5.12.1";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-WDa8pLNDi0vb23FtN95TfRcEK11irm2N+w0Zn1UX5Ao=";
+    hash = "sha256-lqIRiV8mxsmhoty0sLp7xBKX4essL09ertFSd8rXBS4=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
