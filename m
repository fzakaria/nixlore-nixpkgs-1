From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clusternet: fix typo in ldflags
Date: Sat, 12 Dec 2026 02:04:04 +0000
Message-ID: <601128.patch.1148e2ef0a21@nixpkgs.nixlore.dev>
In-Reply-To: <601128@nixpkgs.nixlore.dev>
References: <601128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601128/commits/1148e2ef0a211ed0ba387ed24e6105f2d41f5e12
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clusternet/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clusternet/package.nix b/pkgs/by-name/cl/clusternet/package.nix
index dedf8b5e1660..2139791cc9ec 100644
--- a/pkgs/by-name/cl/clusternet/package.nix
+++ b/pkgs/by-name/cl/clusternet/package.nix
@@ -17,10 +17,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-mMXtiCz4Y5pL77c24RnZ2Uoq5Fh2pkrkApAdkd/xyyw=";
 
-  ldFlags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   # Clusternet hub is disabled due to panic: inlined function github.com/clusternet/clusternet/pkg/hub/apiserver/shadow.(*crdHandler).addStorage.func9.1 missing func info
   subPackages = [
