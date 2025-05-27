From: "Tim Black" <timblaktu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/build-support/fetchgit: remove unrelated .gitignore changes
Date: Tue, 27 May 2025 23:12:59 +0000
Message-ID: <411561.patch.95a780ab52c0@nixpkgs.nixlore.dev>
In-Reply-To: <411561@nixpkgs.nixlore.dev>
References: <411561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411561/commits/95a780ab52c0123f91889699f3779ff1e02a5d58
X-GitHub-Login: timblaktu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.gitignore b/.gitignore
index 5177a02b15b3..4327aeb119e5 100644
--- a/.gitignore
+++ b/.gitignore
@@ -8,7 +8,6 @@
 .nixos-test-history
 .vscode/
 .helix/
-*.vim
 outputs/
 result-*
 result
