From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! cloud-provider-kind: init at 0.6.0
Date: Fri, 11 Apr 2025 13:33:54 +0000
Message-ID: <397940.patch.51bf1b961997@nixpkgs.nixlore.dev>
In-Reply-To: <397940@nixpkgs.nixlore.dev>
References: <397940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397940/commits/51bf1b961997a8866b89d7dcd3b4a218f6cb2dd3
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-provider-kind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloud-provider-kind/package.nix b/pkgs/by-name/cl/cloud-provider-kind/package.nix
index 86b570069b78..7aaf13341491 100644
--- a/pkgs/by-name/cl/cloud-provider-kind/package.nix
+++ b/pkgs/by-name/cl/cloud-provider-kind/package.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
 
   checkFlags = lib.optional
     stdenv.isDarwin
-    "-skip=^Test_firstSuccessfulProbe$"
+    "-skip=^Test_firstSuccessfulProbe$";
 
   meta = {
     description = "Load Balancer implementation for Kubernetes-in-Docker";
