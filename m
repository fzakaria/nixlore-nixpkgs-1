From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: add .cursor to gitignore
Date: Fri, 20 Jun 2025 08:53:01 +0000
Message-ID: <418373.patch.e706ec863d50@nixpkgs.nixlore.dev>
In-Reply-To: <418373@nixpkgs.nixlore.dev>
References: <418373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418373/commits/e706ec863d503ea27cf2bf670a2368a24ce9d60e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index 4327aeb119e5..049dbe70097f 100644
--- a/.gitignore
+++ b/.gitignore
@@ -40,3 +40,6 @@ update-git-commits.txt
 
 # Usually used for manual backports
 .worktree/
+
+# Cursor IDE
+.cursor/
\ No newline at end of file
