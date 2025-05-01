From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] telegram-mac-bin: remove dontBuild attribute
Date: Thu, 01 May 2025 08:30:37 +0000
Message-ID: <403243.patch.dc7a0112e786@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243/commits/dc7a0112e7866c6fc3aa544a4488ec2c2a42efc6
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-mac-bin/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
index 85bf5074f9dd..8cf42df255de 100644
--- a/pkgs/by-name/te/telegram-mac-bin/package.nix
+++ b/pkgs/by-name/te/telegram-mac-bin/package.nix
@@ -13,7 +13,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-fkKpEcpQkufr2k0xDm354ii21mXYf7GeXDe0vCeAIYI=";
   };
 
-  dontBuild = true;
   strictDeps = true;
   __structuredAttrs = true;
 
