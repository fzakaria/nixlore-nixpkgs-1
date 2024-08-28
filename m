From: "brokenpip3" <brokenpip3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bats.libraries: Add brokenpip3 as maintainer
Date: Wed, 28 Aug 2024 22:19:38 +0000
Message-ID: <338040.patch.3b5e411a5faa@nixpkgs.nixlore.dev>
In-Reply-To: <338040@nixpkgs.nixlore.dev>
References: <338040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338040/commits/3b5e411a5faafb30fd8c65e2620572f9cbe669f9
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/bats/libraries.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
index f766bef8dfb1..3e17a931270e 100644
--- a/pkgs/development/interpreters/bats/libraries.nix
+++ b/pkgs/development/interpreters/bats/libraries.nix
@@ -21,7 +21,7 @@
       platforms = lib.platforms.all;
       homepage = "https://github.com/bats-core/bats-assert";
       license = lib.licenses.cc0;
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ brokenpip3 ];
     };
   });
 
@@ -47,7 +47,7 @@
       platforms = lib.platforms.all;
       homepage = "https://github.com/bats-core/bats-file";
       license = lib.licenses.cc0;
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ brokenpip3 ];
     };
   });
 
@@ -98,7 +98,7 @@
       platforms = lib.platforms.all;
       homepage = "https://github.com/bats-core/bats-support";
       license = lib.licenses.cc0;
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ brokenpip3 ];
     };
   });
 }
