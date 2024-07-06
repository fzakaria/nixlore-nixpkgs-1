From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] github: fix llvm/clang label
Date: Sat, 06 Jul 2024 05:08:51 +0000
Message-ID: <324963.patch.9934f2c35ed2@nixpkgs.nixlore.dev>
In-Reply-To: <324963@nixpkgs.nixlore.dev>
References: <324963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324963/commits/9934f2c35ed2447c711daa98901563515ba443d4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 90c25048299e..eff304bb5d65 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -149,7 +149,7 @@
   - any:
     - changed-files:
       - any-glob-to-any-file:
-        - pkgs/development/compilers/llvm/*
+        - pkgs/development/compilers/llvm/**/*
 
 "6.topic: lua":
   - any:
