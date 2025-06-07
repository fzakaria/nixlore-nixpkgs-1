From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balanceofsatoshis: 19.4.10 -> 19.4.14
Date: Sat, 07 Jun 2025 02:25:30 +0000
Message-ID: <414621.patch.207ff798f2fa@nixpkgs.nixlore.dev>
In-Reply-To: <414621@nixpkgs.nixlore.dev>
References: <414621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414621/commits/207ff798f2fa5fc8225ce6a64f5751d79a2fa47d
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balanceofsatoshis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balanceofsatoshis/package.nix b/pkgs/by-name/ba/balanceofsatoshis/package.nix
index 937f7c5d21e8..bac4fa027759 100644
--- a/pkgs/by-name/ba/balanceofsatoshis/package.nix
+++ b/pkgs/by-name/ba/balanceofsatoshis/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "balanceofsatoshis";
-  version = "19.4.10";
+  version = "19.4.14";
 
   src = fetchFromGitHub {
     owner = "alexbosworth";
     repo = "balanceofsatoshis";
     tag = "v${version}";
-    hash = "sha256-WJuxe3k8ZLlkB5SpvE1DSyxQsc5bYEKVsM8tt5vdYOU=";
+    hash = "sha256-lXwE7/7ZWO6GD4SY0BPh/QXNpxkCYJS00Gjna0DkOE0=";
   };
 
-  npmDepsHash = "sha256-dsWYUCPbiF/L3RcdcaWVn6TnU1/XMy9l7eQgHrBYW4o=";
+  npmDepsHash = "sha256-WKpbYzNd0srD8yVB7Xa4v4qF9qHBiHHtKrYitnqEPTM=";
 
   nativeBuildInputs = [ python3 ];
 
