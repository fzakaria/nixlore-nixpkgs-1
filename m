From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irust: 1.71.29 -> 1.71.28
Date: Sun, 22 Dec 2024 00:07:48 +0000
Message-ID: <367243.patch.667ff173da29@nixpkgs.nixlore.dev>
In-Reply-To: <367243@nixpkgs.nixlore.dev>
References: <367243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367243/commits/667ff173da2951ac228c500690b17c9e6fe46df5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ir/irust/package.nix b/pkgs/by-name/ir/irust/package.nix
index 5291ee8675fb..fba871900ac7 100644
--- a/pkgs/by-name/ir/irust/package.nix
+++ b/pkgs/by-name/ir/irust/package.nix
@@ -21,16 +21,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "irust";
-  version = "1.71.29";
+  version = "1.71.28";
 
   src = fetchFromGitHub {
     owner = "sigmaSd";
     repo = "IRust";
     rev = "irust@${version}";
-    hash = "sha256-UKq9sFLhgx1eg0jKhb47NH/HaSdwegh1gES7naXXup0=";
+    hash = "sha256-iXLRJFI+6fqcVm+LolHFFz/vTtT3UhZseH1WH6GwkMo=";
   };
 
-  cargoHash = "sha256-GW2IqWyFkohFTzCqxJoj/U9gi/IrSfG0bXQl7OFc+kI=";
+  cargoHash = "sha256-drcTZuFAX+jUH3BvuX3bkE4polNVapiQnTbAoTjbGgw=";
 
   nativeBuildInputs = [ makeWrapper ];
 
