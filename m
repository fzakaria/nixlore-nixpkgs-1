From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/41] go-containerregistry: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:34 +0000
Message-ID: <419017.patch.a1796ad75c97@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/a1796ad75c970cac66498d38e94d7552cae552ab
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 829476d7f4713a6ca89d96ae9a5c2f1e37efc9a4)
---
 pkgs/by-name/go/go-containerregistry/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-containerregistry/package.nix b/pkgs/by-name/go/go-containerregistry/package.nix
index bd307c577a14..ce03fe8da4fc 100644
--- a/pkgs/by-name/go/go-containerregistry/package.nix
+++ b/pkgs/by-name/go/go-containerregistry/package.nix
@@ -68,6 +68,9 @@ buildGoModule rec {
     description = "Tools for interacting with remote images and registries including crane and gcrane";
     homepage = "https://github.com/google/go-containerregistry";
     license = licenses.asl20;
-    maintainers = with maintainers; [ yurrriq ];
+    maintainers = with maintainers; [
+      yurrriq
+      ryan4yin
+    ];
   };
 }
