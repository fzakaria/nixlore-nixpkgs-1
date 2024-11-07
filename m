From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] .github/labeler.yml: remove darwin and bsd
Date: Thu, 07 Nov 2024 12:24:17 +0000
Message-ID: <354218.patch.4583d42d44b4@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/4583d42d44b4f45fe540be426acbfd483766a6ca
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 77ed9da6df72..1d8e612d4ed3 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -1,3 +1,4 @@
+# NOTE: bsd, darwin and cross-compilation labels are handled by ofborg
 "6.topic: agda":
   - any:
     - changed-files:
@@ -8,12 +9,6 @@
         - pkgs/development/libraries/agda/**/*
         - pkgs/top-level/agda-packages.nix
 
-"6.topic: bsd":
-  - any:
-    - changed-files:
-      - any-glob-to-any-file:
-        - pkgs/os-specific/bsd/**/*
-
 "6.topic: cinnamon":
   - any:
     - changed-files:
@@ -55,14 +50,6 @@
         - pkgs/development/cuda-modules/**/*
         - pkgs/top-level/cuda-packages.nix
 
-"6.topic: darwin":
-  - any:
-    - changed-files:
-      - any-glob-to-any-file:
-        - pkgs/os-specific/darwin/**/*
-        - pkgs/top-level/darwin-aliases.nix
-        - pkgs/top-level/darwin-packages.nix
-
 "6.topic: deepin":
   - any:
     - changed-files:
