From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "labels: fix backport labels for CI workflows"
Date: Mon, 05 May 2025 15:20:01 +0000
Message-ID: <404399.patch.5388d4f37b60@nixpkgs.nixlore.dev>
In-Reply-To: <404399@nixpkgs.nixlore.dev>
References: <404399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404399/commits/5388d4f37b608407b2d947e7008cdcaba8f2561c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 54331e1101775c0e8c0cdc642016ec1a79935cbb.
---
 .github/labeler-no-sync.yml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 0ae69549d6dc..013156bf26a3 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -28,8 +28,6 @@
       - any-glob-to-any-file:
         - .github/workflows/*
         - ci/**/*.*
-
-"backport release-24.11":
   - all:
     - head-branch:
       # r-ryantm's branches have this prefix.
