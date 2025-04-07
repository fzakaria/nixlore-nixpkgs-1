From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] gitignore: ignore worktrees
Date: Mon, 07 Apr 2025 23:38:22 +0000
Message-ID: <396943.patch.3a129bf0ce3b@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/3a129bf0ce3b0a8f4899bcba2bafb748244ed0fc
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6420c7bca86997ad66218dcf4fb902efc7ac4f6)
---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index f6bc21ef41c9..e7caa02c8b66 100644
--- a/.gitignore
+++ b/.gitignore
@@ -36,3 +36,6 @@ update-git-commits.txt
 
 # JetBrains IDEA module declaration file
 /nixpkgs.iml
+
+# Usually used for manual backports
+.worktree/
