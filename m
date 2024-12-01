From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: fix GHA's rebuild-xxx: 5001+ labels
Date: Sun, 01 Dec 2024 19:44:03 +0000
Message-ID: <360853.patch.8265d51a3cb3@nixpkgs.nixlore.dev>
In-Reply-To: <360853@nixpkgs.nixlore.dev>
References: <360853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360853/commits/8265d51a3cb3f7c1f242f951ab8a0f3a3e8360d3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a06822cabfbc17eec185893f8a943c34ecbc76de)
---
 ci/eval/compare.jq | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/compare.jq b/ci/eval/compare.jq
index fb94d525bc03..fa335aadae96 100644
--- a/ci/eval/compare.jq
+++ b/ci/eval/compare.jq
@@ -146,7 +146,7 @@ def diff($before; $after):
       elif .value <= 5000 then
         "2501-5000"
       else
-        "5000+"
+        "5001+"
       end
   )
 )
