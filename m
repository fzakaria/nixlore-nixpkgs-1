From: "Chloe Arciniega" <solely@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vesktop: 1.5.0 -> 1.5.1
Date: Sat, 16 Mar 2024 01:28:09 +0000
Message-ID: <296306.patch.02cbe75ecbd9@nixpkgs.nixlore.dev>
In-Reply-To: <296306@nixpkgs.nixlore.dev>
References: <296306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296306/commits/02cbe75ecbd986da30e68e1796969d7a64d93a6b
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps the Vesktop package to version 1.5.1.
---
 pkgs/by-name/ve/vesktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 26c9efec448a..81340d5798ab 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -24,7 +24,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "Vencord";
