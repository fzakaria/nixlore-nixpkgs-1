From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleuthkit: enable on darwin
Date: Fri, 17 Jan 2025 02:22:47 +0000
Message-ID: <374435.patch.225dfc075110@nixpkgs.nixlore.dev>
In-Reply-To: <374435@nixpkgs.nixlore.dev>
References: <374435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374435/commits/225dfc07511000ebfd7c70b2248b52f90468ebee
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sleuthkit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/sleuthkit/package.nix b/pkgs/by-name/sl/sleuthkit/package.nix
index dcd2912250d7..9b62bea0fc7d 100644
--- a/pkgs/by-name/sl/sleuthkit/package.nix
+++ b/pkgs/by-name/sl/sleuthkit/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       raskin
       gfrascadorio
     ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     sourceProvenance = with sourceTypes; [
       fromSource
       binaryBytecode # dependencies
