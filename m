From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfec: 1.4.2.11 -> 1.4.2.12
Date: Thu, 17 Apr 2025 10:20:48 +0000
Message-ID: <399434.patch.ccbf4cb3ac29@nixpkgs.nixlore.dev>
In-Reply-To: <399434@nixpkgs.nixlore.dev>
References: <399434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399434/commits/ccbf4cb3ac2968562b23bc3c8e98a1a31c07a79f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfec/package.nix b/pkgs/by-name/op/openfec/package.nix
index 613cc2fec671..1fbed3dfc591 100644
--- a/pkgs/by-name/op/openfec/package.nix
+++ b/pkgs/by-name/op/openfec/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "openfec";
-  version = "1.4.2.11";
+  version = "1.4.2.12";
 
   src = fetchzip {
     url = "https://github.com/roc-streaming/openfec/archive/refs/tags/v${version}.tar.gz";
-    hash = "sha256-lBR8vz8whEdPVHAGVq9eRriKtmS5tUAvtoyXwO4AuEs=";
+    hash = "sha256-KOP3LqCZHdEgm+XhzBdNxnJipGC4gpvA57T7mIeSyaE=";
   };
 
   outputs = [
