From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telegram-desktop: 5.10.5 -> 5.10.6
Date: Sun, 26 Jan 2025 14:19:37 +0000
Message-ID: <376983.patch.e0594699349e@nixpkgs.nixlore.dev>
In-Reply-To: <376983@nixpkgs.nixlore.dev>
References: <376983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376983/commits/e0594699349e94a52bf300d302760eb9aeecc26f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v5.10.5...v5.10.6

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v5.10.6
---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index ae2d44e75ea8..bcdedc0babaa 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -46,14 +46,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "5.10.5";
+  version = "5.10.6";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-0BfKWwb+mnlaMD55KKvEMRIFvqBDQCs272lemvXBnjw=";
+    hash = "sha256-ebhedEMXdD3DQDyVHRjs0cNHh4psPDUsNwgosJEVEYI=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
