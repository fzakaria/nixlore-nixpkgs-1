From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: Automatically label CI changes for backport to 25.05
Date: Fri, 16 May 2025 18:56:27 +0000
Message-ID: <407703.patch.ae32b63ccb61@nixpkgs.nixlore.dev>
In-Reply-To: <407703@nixpkgs.nixlore.dev>
References: <407703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407703/commits/ae32b63ccb6108898c8157316d8df2df5a28ce1c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler-no-sync.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index f47b3aaece59..2d4836c58b7b 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -22,7 +22,7 @@
         - doc/**/*
         - nixos/doc/**/*
 
-"backport release-24.11":
+"backport release-25.05":
   - any:
     - changed-files:
       - any-glob-to-any-file:
