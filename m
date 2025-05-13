From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snipe-it: 8.1.0 -> 8.1.2
Date: Tue, 13 May 2025 06:49:58 +0000
Message-ID: <406684.patch.4b167a90196e@nixpkgs.nixlore.dev>
In-Reply-To: <406684@nixpkgs.nixlore.dev>
References: <406684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406684/commits/4b167a90196e3ee026da01e8730a892d94bb501c
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
  - https://github.com/grokability/snipe-it/releases/tag/v8.1.1
  - https://github.com/grokability/snipe-it/releases/tag/v8.1.2
Changelog: https://github.com/grokability/snipe-it/compare/v8.1.0...v8.1.2

Mostly contains UI fixes and improvements

(cherry picked from commit 722064067cd18ca93493eee802dd3e689f994d77)
---
 pkgs/by-name/sn/snipe-it/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
index 23b5928f1888..79b4a7d62a56 100644
--- a/pkgs/by-name/sn/snipe-it/package.nix
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -9,16 +9,16 @@
 
 php84.buildComposerProject2 (finalAttrs: {
   pname = "snipe-it";
-  version = "8.1.0";
+  version = "8.1.2";
 
   src = fetchFromGitHub {
     owner = "grokability";
     repo = "snipe-it";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/yIuoyHkONv94J+MOeahVDXhHbwW1scfwNqcO3NaDwA=";
+    hash = "sha256-tF7lTkmowJAEz2BGNWK2yHkPYafS9Rs5Z98snsbCNQU=";
   };
 
-  vendorHash = "sha256-+TGloF4V/r9lgO5itk2MnQNj3Fsgq8cwUB5zbA1ZQWM=";
+  vendorHash = "sha256-wVRmvxcrsu5ZBPYrIx9p4+ddWTgBBaeLvyqFMPj3iIg=";
 
   postInstall = ''
     snipe_it_out="$out/share/php/snipe-it"
