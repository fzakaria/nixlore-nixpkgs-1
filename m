From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yq-go: add prince213 to maintainers
Date: Mon, 12 May 2025 02:56:34 +0000
Message-ID: <406333.patch.980112aa8533@nixpkgs.nixlore.dev>
In-Reply-To: <406333@nixpkgs.nixlore.dev>
References: <406333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406333/commits/980112aa85330cc32f7e7b63d8836aba0253bf4f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yq-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
index e36a7d0ee4d0..55f6bba7f26f 100644
--- a/pkgs/by-name/yq/yq-go/package.nix
+++ b/pkgs/by-name/yq/yq-go/package.nix
@@ -45,6 +45,7 @@ buildGoModule (finalAttrs: {
     license = [ lib.licenses.mit ];
     maintainers = with lib.maintainers; [
       lewo
+      prince213
       SuperSandro2000
     ];
   };
