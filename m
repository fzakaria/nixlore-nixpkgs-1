From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] OWNERS: drop security team from CI
Date: Fri, 20 Jun 2025 12:33:54 +0000
Message-ID: <418427.patch.7f8fa05b7ca5@nixpkgs.nixlore.dev>
In-Reply-To: <418427@nixpkgs.nixlore.dev>
References: <418427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418427/commits/7f8fa05b7ca5d1634e6630c9e800d7c8cdce6efc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the number of notifications.

(cherry picked from commit a2404e557b2a63efd2652a5461dab9676afcc0c0)
---
 ci/OWNERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 4e2d07891c5d..783b303e78bc 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -14,9 +14,9 @@
 # Processing of this file is implemented in workflows/codeowners-v2.yml
 
 # CI
-/.github/actions                        @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
-/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
-/ci                                     @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
+/.github/actions                        @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
+/.github/workflows                      @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
+/ci                                     @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
 /ci/OWNERS                              @infinisil @philiptaron
 
 # Development support
