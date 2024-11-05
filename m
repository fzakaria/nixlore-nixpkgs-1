From: "Mathieu St-Louis" <matfino+gh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cfn-nag: added meta.mainProgram
Date: Tue, 05 Nov 2024 00:14:38 +0000
Message-ID: <353735.patch.c771f151f8bf@nixpkgs.nixlore.dev>
In-Reply-To: <353735@nixpkgs.nixlore.dev>
References: <353735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353735/commits/c771f151f8bf7e83894f622c99d0a4c469bcb346
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfn-nag/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cf/cfn-nag/package.nix b/pkgs/by-name/cf/cfn-nag/package.nix
index 4ec8f7848cbc..624d968ad46a 100644
--- a/pkgs/by-name/cf/cfn-nag/package.nix
+++ b/pkgs/by-name/cf/cfn-nag/package.nix
@@ -17,6 +17,7 @@ bundlerEnv {
   meta = {
     description = "Linting tool for CloudFormation templates";
     homepage = "https://github.com/stelligent/cfn_nag";
+    mainProgram = "cfn_nag";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ momeemt ];
     platforms = lib.platforms.unix;
