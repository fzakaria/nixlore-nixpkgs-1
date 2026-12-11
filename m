From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ymuse: 0.22 -> 0.23
Date: Fri, 11 Dec 2026 18:33:00 +0000
Message-ID: <600952.patch.6e7182e77b83@nixpkgs.nixlore.dev>
In-Reply-To: <600952@nixpkgs.nixlore.dev>
References: <600952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600952/commits/6e7182e77b832101bfb5981bab30c74e7d966efc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ym/ymuse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ym/ymuse/package.nix b/pkgs/by-name/ym/ymuse/package.nix
index 37ccce4aad0e..dcb00eff9fe8 100644
--- a/pkgs/by-name/ym/ymuse/package.nix
+++ b/pkgs/by-name/ym/ymuse/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ymuse";
-  version = "0.22";
+  version = "0.23";
 
   src = fetchFromGitHub {
     owner = "yktoo";
     repo = "ymuse";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WbIeqOAhdqxU8EvHEsG7ASwy5xZG1domZKT5ccOggHg=";
+    hash = "sha256-RGqp+O3OnLKCGsdh6Hx6PnT+IW9a5mFWbWU7qo4y1mo=";
   };
 
-  vendorHash = "sha256-YT4JiieVI6/t4inezE3K2WQBI51W+/MoWr7R/uBzn+8=";
+  vendorHash = "sha256-BopxkndkJGCauHnUUoW3MCb+EX2aOVcFqp8w1YPWStA=";
 
   nativeBuildInputs = [
     pkg-config
