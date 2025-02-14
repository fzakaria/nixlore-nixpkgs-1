From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kappanhang: provide literal repo attribute to fetchFromGitHub
Date: Fri, 14 Feb 2025 11:55:31 +0000
Message-ID: <382022.patch.37005bb16018@nixpkgs.nixlore.dev>
In-Reply-To: <382022@nixpkgs.nixlore.dev>
References: <382022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382022/commits/37005bb1601889adb1741a4101430cc353518c03
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kappanhang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kappanhang/package.nix b/pkgs/by-name/ka/kappanhang/package.nix
index 7dd736dd30b4..62e76c912db0 100644
--- a/pkgs/by-name/ka/kappanhang/package.nix
+++ b/pkgs/by-name/ka/kappanhang/package.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "nonoo";
-    repo = pname;
+    repo = "kappanhang";
     rev = "v${version}";
     hash = "sha256-l0V2NVzLsnpPe5EJcr5i9U7OGaYzNRDd1f/ogrdCnvk=";
   };
