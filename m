From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING.md: fix broken staging graph in newer mermaid versions
Date: Mon, 21 Oct 2024 14:55:25 +0000
Message-ID: <350258.patch.15d41d4f1de4@nixpkgs.nixlore.dev>
In-Reply-To: <350258@nixpkgs.nixlore.dev>
References: <350258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350258/commits/15d41d4f1de4bcac0bd2653ee0205bf752bcfb72
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index bc9927fe10d2..8ccd2e59f53d 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -392,14 +392,10 @@ Here is a Git history diagram showing the flow of commits between the three bran
 } }%%
 gitGraph
     commit id:" "
-    branch staging-next
     branch staging
+    commit id:"  "
+    branch staging-next
 
-    checkout master
-    checkout staging
-    checkout master
-    commit id:"    "
-    checkout staging-next
     merge master id:"automatic"
     checkout staging
     merge staging-next id:"automatic "
