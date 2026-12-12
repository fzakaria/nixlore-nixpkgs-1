From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeno: fix typo of ldflags
Date: Sat, 12 Dec 2026 02:46:06 +0000
Message-ID: <601139.patch.9cf5cca33d2c@nixpkgs.nixlore.dev>
In-Reply-To: <601139@nixpkgs.nixlore.dev>
References: <601139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601139/commits/9cf5cca33d2c345194e7282f5105b3a99033e80d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeno/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zeno/package.nix b/pkgs/by-name/ze/zeno/package.nix
index 138c66d4f85e..7a28d871365e 100644
--- a/pkgs/by-name/ze/zeno/package.nix
+++ b/pkgs/by-name/ze/zeno/package.nix
@@ -17,10 +17,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-Rg2T1li/aGKL5Ai7+v/b5hrnYgP0wRp7f8yCjUrJdzM=";
 
   env.CGO_ENABLED = true;
-  ldFlags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   # Attempts to access internet
   doCheck = false;
