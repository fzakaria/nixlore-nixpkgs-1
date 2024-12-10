From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.2-unstable-2024-11-02 -> 11.2-unstable-2024-12-10
Date: Tue, 10 Dec 2024 11:23:44 +0000
Message-ID: <363882.patch.2e1411dc2f28@nixpkgs.nixlore.dev>
In-Reply-To: <363882@nixpkgs.nixlore.dev>
References: <363882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363882/commits/2e1411dc2f28a175567e505d41c318aa56680ea7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index acc989e0283a..4338358ed1af 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.2-unstable-2024-11-02";
+  version = "11.2-unstable-2024-12-10";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "6b6651de318c3360aa2711a445659f372ffe894e";
-    hash = "sha256-9x1u60jflESAHgP0gwIDVFwhI5XU5gsAiXaic8zdW2U=";
+    rev = "9228fbb69835a8b414cba028d56ee7ddf4479e14";
+    hash = "sha256-qvkkRc3UivsAAu9b48K+6dpl91MDnTsU/zyN4hfKUCo=";
   };
 
   buildInputs = [
