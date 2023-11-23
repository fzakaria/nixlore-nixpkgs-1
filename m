From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Thu, 23 Nov 2023 21:04:01 +0000
Message-ID: <267320.c1824899901@nixpkgs.nixlore.dev>
In-Reply-To: <267320@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#issuecomment-1824899901
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie woodpecker 2.0 is released. Is this PR still being worked on? Do you need any help testing?

EDIT:
Here is a patch to bump this to 2.0.0:
```
From 2090f95e322260cc1c44fc0ad37cd4ca8c9c9f2a Mon Sep 17 00:00:00 2001
From: Pablo Ovelleiro Corral <mail@pablo.tools>
Date: Thu, 23 Nov 2023 22:44:54 +0100
Subject: [PATCH] Update to 2.0.0 release

---
 .../tools/continuous-integration/woodpecker/common.nix      | 6 +++---
 .../tools/continuous-integration/woodpecker/frontend.nix    | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index f3009ce6a286..c3144d0bc306 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,8 +1,8 @@
 { lib, fetchFromGitHub }:
 let
-  version = "2.0.0-rc.0";
-  srcHash = "sha256-n4rJNBgOQV4rKoFirHW63q520HF8PYBmtwx7iEmht+E=";
-  vendorHash = "sha256-/GOwsrYzVoYjJZ27sp/gzp1N3de6P16v+kHY1u1wTKs=";
+  version = "2.0.0";
+  srcHash = "sha256-nq8XUZB68WpIKrz4eluJQ96ujGVRvb980QF3CHjO4iA=";
+  vendorHash = "sha256-Nt+5X1cbgoqDiZhHu7I3Ws9GpYys41BVZtAYvDfTlbk=";
   yarnHash = "sha256-IZbhn95wBCeh0DJDe+S/9Vqx4CHAQ+4QA5jp6xc9hmY=";
 in
 {
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
index d01b78aa2975..76600326e060 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
@@ -12,7 +12,7 @@ let
       hash = "sha256-mED3h+mY+4H465m02ewFK/BgA1i/PQ+ksUNxBlgpUoI=";
     };
 
-    vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+    vendorHash = "sha256-+BexCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
   });
 in
 mkYarnPackage {
-- 
2.42.0
```
