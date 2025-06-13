From: "Antonio Escalera" <207777671+aescalera-defenseunicorns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fmt: nix fmt zarf
Date: Fri, 13 Jun 2025 15:10:11 +0000
Message-ID: <416477.patch.833492bcd5c9@nixpkgs.nixlore.dev>
In-Reply-To: <416477@nixpkgs.nixlore.dev>
References: <416477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416477/commits/833492bcd5c92956a253058489bc918dc1a3f668
X-GitHub-Login: aescalera-defenseunicorns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index eb18ff5d88b3..d2603df87992 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
   vendorHash = "sha256-AJd/QVL+ZoLORqeYrC/WkRtggYd3nhg8AEZ9Gb1j2tQ=";
   proxyVendor = true;
 
-  nativeBuildInputs = [installShellFiles];
+  nativeBuildInputs = [ installShellFiles ];
 
   preBuild = ''
     mkdir -p build/ui
