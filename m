From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] telegram-mac-bin: update hash attribute
Date: Thu, 01 May 2025 08:30:36 +0000
Message-ID: <403243.patch.73b727e8864a@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243/commits/73b727e8864a19ff3656b440b6a8186a9354207e
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
---
 pkgs/by-name/te/telegram-mac-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
index 23c781f783e1..85bf5074f9dd 100644
--- a/pkgs/by-name/te/telegram-mac-bin/package.nix
+++ b/pkgs/by-name/te/telegram-mac-bin/package.nix
@@ -10,7 +10,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "13.2.0.283494";
   src = fetchzip {
     url = "https://osx.telegram.org/updates/Telegram-${finalAttrs.version}.app.zip";
-    sha256 = "fkKpEcpQkufr2k0xDm354ii21mXYf7GeXDe0vCeAIYI=";
+    hash = "sha256-fkKpEcpQkufr2k0xDm354ii21mXYf7GeXDe0vCeAIYI=";
   };
 
   dontBuild = true;
