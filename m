From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stig: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 19:42:21 +0000
Message-ID: <383465.patch.75007d54ed78@nixpkgs.nixlore.dev>
In-Reply-To: <383465@nixpkgs.nixlore.dev>
References: <383465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383465/commits/75007d54ed7860afe4fd9f462dfecdbc2d30e07a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/by-name/st/stig/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/st/stig/package.nix b/pkgs/by-name/st/stig/package.nix
index 03e1ea67b271..307995c9bfc9 100644
--- a/pkgs/by-name/st/stig/package.nix
+++ b/pkgs/by-name/st/stig/package.nix
@@ -35,8 +35,6 @@ python3Packages.buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  dontUseSetuptoolsCheck = true;
-
   preCheck = ''
     export LC_ALL=C
   '';
