From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: remove automatic backport for CI
Date: Mon, 02 Jun 2025 16:07:58 +0000
Message-ID: <413281.patch.60083e618dea@nixpkgs.nixlore.dev>
In-Reply-To: <413281@nixpkgs.nixlore.dev>
References: <413281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413281/commits/60083e618deaf3b4e265d95f7effcf6804f22994
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be done from master directly now.
---
 .github/labeler-no-sync.yml | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index f47b3aaece59..daffb16e30ae 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -22,11 +22,4 @@
         - doc/**/*
         - nixos/doc/**/*
 
-"backport release-24.11":
-  - any:
-    - changed-files:
-      - any-glob-to-any-file:
-        - .github/workflows/*
-        - ci/**/*.*
-
 # keep-sorted end
