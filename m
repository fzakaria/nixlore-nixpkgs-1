From: "Dominic Evans" <dominic.evans@uk.ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibmcloud-cli: remove CF notices
Date: Mon, 18 Nov 2024 23:16:26 +0000
Message-ID: <357112.patch.665b3788d3bc@nixpkgs.nixlore.dev>
In-Reply-To: <357112@nixpkgs.nixlore.dev>
References: <357112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357112/commits/665b3788d3bcc132f1795d146a8ad782c4ac3a03
X-GitHub-Login: dnwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are no longer shipped since v2.28.0

Signed-off-by: Dominic Evans <dominic.evans@uk.ibm.com>
---
 pkgs/tools/admin/ibmcloud-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/ibmcloud-cli/default.nix b/pkgs/tools/admin/ibmcloud-cli/default.nix
index f209c50fc909..47b5d2a28504 100644
--- a/pkgs/tools/admin/ibmcloud-cli/default.nix
+++ b/pkgs/tools/admin/ibmcloud-cli/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -D ibmcloud $out/bin/ibmcloud
     mkdir -p $out/share/ibmcloud
-    cp CF_CLI_Notices.txt CF_CLI_SLC_Notices.txt LICENSE NOTICE $out/share/ibmcloud
+    cp LICENSE NOTICE $out/share/ibmcloud
     export HOME=$(mktemp -d)
     installShellCompletion --cmd ibmcloud --bash <($out/bin/ibmcloud --generate-bash-completion)
 
