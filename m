From: "misilelaboratory" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perl: 5.40.0 -> 5.40.1
Date: Wed, 22 Jan 2025 12:39:21 +0000
Message-ID: <375815.patch.702d03842740@nixpkgs.nixlore.dev>
In-Reply-To: <375815@nixpkgs.nixlore.dev>
References: <375815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375815/commits/702d03842740b572ee77bfb3d949ef0929a756d5
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelaboratory <misileminecord@gmail.com>
---
 pkgs/development/interpreters/perl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 8fd99172be10..3c27f488b361 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -65,8 +65,8 @@ in rec {
   # Maint version
   perl540 = callPackage ./interpreter.nix {
     self = perl540;
-    version = "5.40.0";
-    sha256 = "sha256-x0A0jzVzljJ6l5XT6DI7r9D+ilx4NfwcuroMyN/nFh8=";
+    version = "5.40.1";
+    sha256 = "sha256-AvjEW7N57Qw951FPrUjHFP1Gvo8LU2v9UyAFAWWh7iY=";
     inherit passthruFun;
   };
 }
