From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: 1.19.1 -> 1.19.2
Date: Sun, 10 Mar 2024 23:36:23 +0000
Message-ID: <294861.patch.9c30e3115864@nixpkgs.nixlore.dev>
In-Reply-To: <294861@nixpkgs.nixlore.dev>
References: <294861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294861/commits/9c30e3115864a1c6eeee0535e47107f7d33a213e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.nlnetlabs.nl/news/2024/Mar/07/unbound-1.19.2-released/
(cherry picked from commit 40365d01451013824fa8538b9dc90c35d997acc1)
---
 pkgs/tools/networking/unbound/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index 2298ea0d7003..a921f5be66a8 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -49,11 +49,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unbound";
-  version = "1.19.1";
+  version = "1.19.2";
 
   src = fetchurl {
     url = "https://nlnetlabs.nl/downloads/unbound/unbound-${finalAttrs.version}.tar.gz";
-    hash = "sha256-vB1Xbz3YRqBzmtxB/6pwJATGdn0rYILeufL5fLsko6k=";
+    hash = "sha256-zFYNNFc0ImwbOecadpeX5/3eImXLt3685UJwS7pInlU=";
   };
 
   outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
