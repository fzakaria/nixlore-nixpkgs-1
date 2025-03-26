From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] paratest: unbreak
Date: Wed, 26 Mar 2025 21:09:21 +0000
Message-ID: <393510.patch.2e6e4dbf3f48@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/2e6e4dbf3f483cf01f26bfcc6e22795468bd54f1
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paratest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paratest/package.nix b/pkgs/by-name/pa/paratest/package.nix
index 532e923e4e9d..edac2974fd91 100644
--- a/pkgs/by-name/pa/paratest/package.nix
+++ b/pkgs/by-name/pa/paratest/package.nix
@@ -1,11 +1,11 @@
 {
-  php,
+  php83,
   fetchFromGitHub,
   lib,
   versionCheckHook,
 }:
 
-(php.withExtensions ({ enabled, all }: enabled ++ [ all.pcov ])).buildComposerProject2
+(php83.withExtensions ({ enabled, all }: enabled ++ [ all.pcov ])).buildComposerProject2
   (finalAttrs: {
     pname = "paratest";
     version = "7.8.2";
