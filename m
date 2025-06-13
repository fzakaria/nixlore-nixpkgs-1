From: "Antonio Escalera" <207777671+aescalera-defenseunicorns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] upd(pkgs/zarf): update hashes
Date: Fri, 13 Jun 2025 15:10:13 +0000
Message-ID: <416477.patch.d1ed785afca6@nixpkgs.nixlore.dev>
In-Reply-To: <416477@nixpkgs.nixlore.dev>
References: <416477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416477/commits/d1ed785afca6e224da731354fd8aa49d10dd6066
X-GitHub-Login: aescalera-defenseunicorns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index d2603df87992..466c739233e9 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -13,10 +13,10 @@ buildGoModule rec {
     owner = "zarf-dev";
     repo = "zarf";
     tag = "v${version}";
-    hash = "sha256-UoTbw5QW9HpGDWHOC0Wv/4FaTKWEztHRp/XAOatqqjs=";
+    hash = "sha256-PHVv4Eh1Jo6mDzmeCUeg+rSbyE1e77XVbbybez1nA/k=";
   };
 
-  vendorHash = "sha256-AJd/QVL+ZoLORqeYrC/WkRtggYd3nhg8AEZ9Gb1j2tQ=";
+  vendorHash = "sha256-cviYtUgpgBSJimQ854zOO2JxDuh18w9kdD9sYxWpyDo=";
   proxyVendor = true;
 
   nativeBuildInputs = [ installShellFiles ];
