From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] labels: remove automatic backport for CI
Date: Thu, 05 Jun 2025 23:14:36 +0000
Message-ID: <414371.patch.60083e618dea@nixpkgs.nixlore.dev>
In-Reply-To: <414371@nixpkgs.nixlore.dev>
References: <414371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414371/commits/60083e618deaf3b4e265d95f7effcf6804f22994
X-GitHub-Login: felixsinger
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
