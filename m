From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] telegram-desktop: 5.11.1 -> 5.12.0
Date: Thu, 13 Mar 2025 12:28:55 +0000
Message-ID: <389493.patch.39c8c8d2299b@nixpkgs.nixlore.dev>
In-Reply-To: <389493@nixpkgs.nixlore.dev>
References: <389493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389493/commits/39c8c8d2299bce8283b268e03aeb9e28e127faf2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v5.11.1...v5.12.0

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v5.12.0
(cherry picked from commit e144060c447c83ede5f32e29bc81785c95f43d24)
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index d7458082b70f..e801d1c4ec91 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -46,14 +46,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "5.11.1";
+  version = "5.12.0";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-lhZ/RSHRr+yaOAec5GOM2mrU0dNQbUxd4g7w+oAF+ZY=";
+    hash = "sha256-WDa8pLNDi0vb23FtN95TfRcEK11irm2N+w0Zn1UX5Ao=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
