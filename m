From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github: add llvm/clang label
Date: Fri, 31 May 2024 03:54:43 +0000
Message-ID: <316070.patch.57c8bec62d5b@nixpkgs.nixlore.dev>
In-Reply-To: <316070@nixpkgs.nixlore.dev>
References: <316070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316070/commits/57c8bec62d5b2ea78be89648dd8b6d5697852ba4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 57086953f8d0..3c47566a0766 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -134,6 +134,12 @@
       - any-glob-to-any-file:
         - lib/**
 
+"6.topic: llvm/clang":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+        - pkgs/development/compilers/llvm/*
+
 "6.topic: lua":
   - any:
     - changed-files:
