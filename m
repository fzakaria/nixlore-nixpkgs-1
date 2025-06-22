From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] nixos/tests/minio: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 04:59:45 +0000
Message-ID: <418916.patch.2493f96246de@nixpkgs.nixlore.dev>
In-Reply-To: <418916@nixpkgs.nixlore.dev>
References: <418916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418916/commits/2493f96246de31f0a62c76c02fd26e666148f8d0
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/minio.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index baef07aec993..bf3a74e6330d 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -48,7 +48,10 @@ in
 {
   name = "minio";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ bachp ];
+    maintainers = [
+      bachp
+      ryan4yin
+    ];
   };
 
   nodes = {
