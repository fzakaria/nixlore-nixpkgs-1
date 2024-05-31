From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix testers.testEqualContents fragment link
Date: Fri, 31 May 2024 10:34:08 +0000
Message-ID: <316122.patch.a2f94bf7abd3@nixpkgs.nixlore.dev>
In-Reply-To: <316122@nixpkgs.nixlore.dev>
References: <316122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316122/commits/a2f94bf7abd34c5edc1263dfcf23285aecc1e4b7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b25101d1fb26045f3901a9e7832a04fde02c3946)
---
 doc/build-helpers/testers.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 80d293cf1c70..34cfc00a4953 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -205,7 +205,7 @@ runCommand "example" {
 
 :::
 
-## `testEqualContents` {#tester-equalContents}
+## `testEqualContents` {#tester-testEqualContents}
 
 Check that two paths have the same contents.
 
