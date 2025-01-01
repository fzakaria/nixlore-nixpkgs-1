From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] ci/check-shell: fix `ci/**` path
Date: Wed, 01 Jan 2025 09:49:54 +0000
Message-ID: <369914.patch.e30b13681834@nixpkgs.nixlore.dev>
In-Reply-To: <369914@nixpkgs.nixlore.dev>
References: <369914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369914/commits/e30b136818342b548a4614c5100453193d1a8c0e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c318085efa8153fa8cb957d3e2ff1c63dd76413f)
---
 .github/workflows/check-shell.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index 18ec9780b56b..316813879e81 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -4,7 +4,7 @@ on:
   pull_request_target:
     paths:
       - 'shell.nix'
-      - './ci/**'
+      - 'ci/**'
 
 permissions: {}
 
