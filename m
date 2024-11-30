From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/check-shell: fix `ci/**` path
Date: Sat, 30 Nov 2024 02:35:17 +0000
Message-ID: <360283.patch.c318085efa81@nixpkgs.nixlore.dev>
In-Reply-To: <360283@nixpkgs.nixlore.dev>
References: <360283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360283/commits/c318085efa8153fa8cb957d3e2ff1c63dd76413f
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
