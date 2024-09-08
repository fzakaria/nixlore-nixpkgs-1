From: "cheeseecake" <chanelnotesu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: fix electron version
Date: Sun, 08 Sep 2024 02:40:16 +0000
Message-ID: <340427.patch.416c6ee2174b@nixpkgs.nixlore.dev>
In-Reply-To: <340427@nixpkgs.nixlore.dev>
References: <340427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340427/commits/416c6ee2174bb746cfe5dbc79b5bfcad9700d426
X-GitHub-Login: cheeseecake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/321540
---
 pkgs/top-level/all-packages.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1415f7c7e3f3..25040c0714b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5543,11 +5543,6 @@ with pkgs;
 
   loccount = callPackage ../development/tools/misc/loccount { };
 
-  logseq = callPackage ../by-name/lo/logseq/package.nix {
-    # electron version from: https://github.com/logseq/logseq/blob/0.10.9/package.json#L116
-    electron = electron_27;
-  };
-
   long-shebang = callPackage ../misc/long-shebang { };
 
   lssecret = callPackage ../misc/lssecret {};
