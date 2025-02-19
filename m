From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] maubot: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:59:06 +0000
Message-ID: <383487.patch.ae07f630cf6e@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/ae07f630cf6e80f56d088bfb9d207eb368ba2f35
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/tools/networking/maubot/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
index add134333a46..f42051761540 100644
--- a/pkgs/tools/networking/maubot/default.nix
+++ b/pkgs/tools/networking/maubot/default.nix
@@ -93,9 +93,6 @@ let
       rm $out/example-config.yaml
     '';
 
-    # Setuptools is trying to do python -m maubot test
-    dontUseSetuptoolsCheck = true;
-
     pythonImportsCheck = [
       "maubot"
     ];
