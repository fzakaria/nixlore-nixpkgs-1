From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tests.testers.hasPkgConfigModules: Fix typo in comment
Date: Mon, 29 Apr 2024 15:05:51 +0000
Message-ID: <307770.patch.c150eb5e442d@nixpkgs.nixlore.dev>
In-Reply-To: <307770@nixpkgs.nixlore.dev>
References: <307770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307770/commits/c150eb5e442d717fc43c9e3b4475b547b03ba67d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/hasPkgConfigModules/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tests.nix b/pkgs/build-support/testers/hasPkgConfigModules/tests.nix
index 73fe7ecf43a6..bf992d040b4b 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tests.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tests.nix
@@ -1,5 +1,5 @@
 # cd nixpkgs
-# nix-build -A tests.testers.hasPkgConfigModule
+# nix-build -A tests.testers.hasPkgConfigModules
 { lib, testers, miniz, zlib, openssl, runCommand }:
 
 lib.recurseIntoAttrs {
