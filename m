From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: ignore worktrees
Date: Mon, 31 Mar 2025 02:47:51 +0000
Message-ID: <394773.patch.b6420c7bca86@nixpkgs.nixlore.dev>
In-Reply-To: <394773@nixpkgs.nixlore.dev>
References: <394773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394773/commits/b6420c7bca86997ad66218dcf4fb902efc7ac4f6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index c40a3184e35c..4327aeb119e5 100644
--- a/.gitignore
+++ b/.gitignore
@@ -37,3 +37,6 @@ update-git-commits.txt
 
 # JetBrains IDEA module declaration file
 /nixpkgs.iml
+
+# Usually used for manual backports
+.worktree/
