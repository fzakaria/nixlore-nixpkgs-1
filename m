From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] .github/labeler: remove "backport release-24.11" auto label
Date: Tue, 01 Jul 2025 12:49:10 +0000
Message-ID: <421486.patch.e83d9fbf169c@nixpkgs.nixlore.dev>
In-Reply-To: <421486@nixpkgs.nixlore.dev>
References: <421486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421486/commits/e83d9fbf169c90bfd9d784f11c8fcc303181e388
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.11 is unmaintained.
---
 .github/labeler-no-sync.yml | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index cb7e413fb5c4..850b11837ef0 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -22,13 +22,6 @@
               - doc/**/*
               - nixos/doc/**/*
 
-"backport release-24.11":
-  - any:
-      - changed-files:
-          - any-glob-to-any-file:
-              - .github/workflows/*
-              - ci/**/*.*
-
 "backport release-25.05":
   - any:
       - changed-files:
