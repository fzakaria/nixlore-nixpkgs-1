From: "Finn Landweber" <finn@landweber.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloudPackages generate.sh: added jq dependency
Date: Thu, 11 Jan 2024 16:33:41 +0000
Message-ID: <280311.patch.fb32d1b9ed3d@nixpkgs.nixlore.dev>
In-Reply-To: <280311@nixpkgs.nixlore.dev>
References: <280311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280311/commits/fb32d1b9ed3d0b3ed26b3f2655a78ed403efc2c5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4045c52a334d63260f901ce0cd4515589650d25d)
---
 pkgs/servers/nextcloud/packages/generate.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
index 48960ab24dec..b97673a54eee 100755
--- a/pkgs/servers/nextcloud/packages/generate.sh
+++ b/pkgs/servers/nextcloud/packages/generate.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../.. -i bash -p nc4nix
+#! nix-shell -I nixpkgs=../../../.. -i bash -p nc4nix jq
 
 set -e
 set -u
