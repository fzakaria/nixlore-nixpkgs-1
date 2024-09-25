From: "Peter Kristensen" <peter.Kristensen@databricks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-node-shell: enable for all unix platforms
Date: Wed, 25 Sep 2024 14:52:17 +0000
Message-ID: <344450.patch.ce80d6f41e12@nixpkgs.nixlore.dev>
In-Reply-To: <344450@nixpkgs.nixlore.dev>
References: <344450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344450/commits/ce80d6f41e127a81adcf3ba3ce8fde343247ad36
X-GitHub-Login: ptxmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubectl-node-shell/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
index 934d1c9151dc..06c64497747a 100644
--- a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
+++ b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
@@ -28,6 +28,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/kvaps/kubectl-node-shell";
     license = licenses.asl20;
     maintainers = with maintainers; [ jocelynthode ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
