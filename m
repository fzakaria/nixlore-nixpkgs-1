From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore(mergify): remove not relevant Tag check
Date: Tue, 17 Dec 2024 07:54:15 +0000
Message-ID: <365804.patch.799d9d3aa2d7@nixpkgs.nixlore.dev>
In-Reply-To: <365804@nixpkgs.nixlore.dev>
References: <365804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365804/commits/799d9d3aa2d74f148409b0ba6744790a66479a4d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Tag check is used to tag pull requests and not relevant in the
Mergify context.
---
 .mergify.yml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.mergify.yml b/.mergify.yml
index 761678fd3fa0..83791c36780c 100644
--- a/.mergify.yml
+++ b/.mergify.yml
@@ -12,7 +12,6 @@ queue_rules:
       - check-success=Outpaths (x86_64-linux)
       - check-success=Process
       - check-success=Request
-      - check-success=Tag
       - check-success=editorconfig-check
       - check-success=label-pr
       - check-success=nix-files-parseable-check
