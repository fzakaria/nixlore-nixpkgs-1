From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] git-blame-ignore-revs: Add previous commit
Date: Mon, 07 Apr 2025 23:39:22 +0000
Message-ID: <396943.patch.a215622da4f0@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/a215622da4f0d47c3e6c50ace8927f1141345a0f
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And enable use of the auto-rebase script: https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts/auto-rebase

(branch-equivalent to commit 49cf547427c17515d4b2c7a669ffdbe123d7eac8)
---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 626fa4b73299..09b64a40b218 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -209,3 +209,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # treewide nixfmt reformat pass 1, master, staging and staging-next
 d9d87c51960050e89c79e4025082ed965e770d68
+
+# treewide format of all Nix files
+14182c19701221692b84e7428e5b7281b099967a # !autorebase nix-shell --run treefmt
