From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] nixos/tests/minio: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:24 +0000
Message-ID: <419017.patch.ef2977785349@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/ef2977785349e9c750436ae3bd5f0ae92760482c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2493f96246de31f0a62c76c02fd26e666148f8d0)
---
 nixos/tests/minio.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index d4d34ea660f0..230e8e3701be 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -49,7 +49,10 @@ import ./make-test-python.nix (
   {
     name = "minio";
     meta = with pkgs.lib.maintainers; {
-      maintainers = [ bachp ];
+      maintainers = [
+        bachp
+        ryan4yin
+      ];
     };
 
     nodes = {
