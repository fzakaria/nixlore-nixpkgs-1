From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/72] trigger build on new tag
Date: Tue, 01 Apr 2025 12:36:56 +0000
Message-ID: <395161.patch.c7b20cbf4086@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/c7b20cbf4086f7d91a03ae359b3c65b009f3ffa9
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 2 ++
 wfslib                      | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 3ea6ea45509d..30d8a9901c2c 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -4,6 +4,8 @@ on:
   push:
     branches:
       - master
+    tags:
+      - "*"
   pull_request:
   schedule:
     # Every week
diff --git a/wfslib b/wfslib
index 34c77844a85e..32eab20ff926 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 34c77844a85e951c2ecc49c5f09af2d52e3a45c5
+Subproject commit 32eab20ff9261d386037945bf79cdc6d99c83830
