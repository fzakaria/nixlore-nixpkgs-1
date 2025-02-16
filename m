From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nodePackages: migrate to nodejs_22
Date: Sun, 16 Feb 2025 13:11:34 +0000
Message-ID: <382557.patch.e99dc4128d23@nixpkgs.nixlore.dev>
In-Reply-To: <382557@nixpkgs.nixlore.dev>
References: <382557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382557/commits/e99dc4128d23c6cfe8d86e8dc4ea1f6edfbcff0a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/generate.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
index 1a65ebd6cd26..3e4f6218da12 100755
--- a/pkgs/development/node-packages/generate.sh
+++ b/pkgs/development/node-packages/generate.sh
@@ -13,7 +13,7 @@ rm -f ./node-env.nix
     -i node-packages.json \
     -o node-packages.nix \
     -c composition.nix \
-    --pkg-name nodejs_18
+    --pkg-name nodejs_22
 
 # using --no-out-link in nix-build argument would cause the
 # gc to run before the script finishes
