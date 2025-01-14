From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_seahub:_11.0.12_=E2=86=92_12.0.7?=
Date: Tue, 14 Jan 2025 17:13:14 +0000
Message-ID: <373781.patch.a3a228a7212b@nixpkgs.nixlore.dev>
In-Reply-To: <373781@nixpkgs.nixlore.dev>
References: <373781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373781/commits/a3a228a7212b5cd071f1a6f1469d907874cdccdb
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #373705
---
 pkgs/by-name/se/seahub/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seahub/package.nix b/pkgs/by-name/se/seahub/package.nix
index b1df123cd814..854d0cde9cd4 100644
--- a/pkgs/by-name/se/seahub/package.nix
+++ b/pkgs/by-name/se/seahub/package.nix
@@ -6,16 +6,17 @@
   nixosTests,
   seafile-server,
 }:
+
 python3.pkgs.buildPythonApplication rec {
   pname = "seahub";
-  version = "11.0.12";
+  version = "12.0.6-pro";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seahub";
-    rev = "d998361dd890cac3f6d6ebec3af47a589e0332bc"; # using a fixed revision because upstream may re-tag releases :/
-    hash = "sha256-n56sRZ9TVb37JA0+12ZoF2Mt7dADjaYk7V0PmdBY0EU=";
+    rev = "cb1460c0d5c2ec909587ff8ecb66381e330ff3cc"; # Using a fixed revision because upstream may re-tag releases
+    hash = "sha256-pqKMuWO5r1TfLFyZOdRC0lN1y9+cVcrr1b8jKiBjT8g=";
   };
 
   dontBuild = true;
