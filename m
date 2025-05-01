From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] telegram-mac-bin: 13.2.0.283494 -> 13.4.0.283679
Date: Thu, 01 May 2025 08:30:38 +0000
Message-ID: <403243.patch.78bec2af5b86@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243/commits/78bec2af5b865ef23b710e60e59cf0974d8fb73e
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-mac-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
index 8cf42df255de..88a3e004a432 100644
--- a/pkgs/by-name/te/telegram-mac-bin/package.nix
+++ b/pkgs/by-name/te/telegram-mac-bin/package.nix
@@ -7,10 +7,10 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "telegram-mac-bin";
-  version = "13.2.0.283494";
+  version = "13.4.0.283679";
   src = fetchzip {
     url = "https://osx.telegram.org/updates/Telegram-${finalAttrs.version}.app.zip";
-    hash = "sha256-fkKpEcpQkufr2k0xDm354ii21mXYf7GeXDe0vCeAIYI=";
+    hash = "FdgyhV8sQvEzmufeEmFZAIq1o0Pxn8GvjOIpR03jOmk=";
   };
 
   strictDeps = true;
