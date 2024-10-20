From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coyim: add maintainer
Date: Sun, 20 Oct 2024 12:36:14 +0000
Message-ID: <350013.patch.33283c8e665b@nixpkgs.nixlore.dev>
In-Reply-To: <350013@nixpkgs.nixlore.dev>
References: <350013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350013/commits/33283c8e665b2ddf9184f5a3f53358015dd28485
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coyim/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/coyim/package.nix b/pkgs/by-name/co/coyim/package.nix
index b45522006890..06eac7b7786d 100644
--- a/pkgs/by-name/co/coyim/package.nix
+++ b/pkgs/by-name/co/coyim/package.nix
@@ -35,5 +35,6 @@ buildGoModule {
     license = lib.licenses.gpl3;
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     broken = stdenv.hostPlatform.isDarwin;
+    maintainers = with lib.maintainers; [ PapayaJackal ];
   };
 }
