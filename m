From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2025-05-16 -> 0-unstable-2025-05-27
Date: Wed, 28 May 2025 06:15:23 +0000
Message-ID: <411650.patch.0a6ee162add2@nixpkgs.nixlore.dev>
In-Reply-To: <411650@nixpkgs.nixlore.dev>
References: <411650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411650/commits/0a6ee162add2ea3b25c099eb19024c9a7bf1785a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index e7efaa7f2a5f..fce56d962a87 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -21,12 +21,12 @@
 
 rustPlatform.buildRustPackage {
   pname = "crosvm";
-  version = "0-unstable-2025-05-16";
+  version = "0-unstable-2025-05-27";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "581ccb06d726b037fd75f64ef964b3d0eb989e33";
-    hash = "sha256-U4qWUPuGuAJlTMFY3qHTrlSmNYgxzuYxCHzZZ2O48FA=";
+    rev = "43034b2f649f987a8bbb7a757c5f9f761343cd57";
+    hash = "sha256-ez7ciW17SDAjrXWeld51jyHeKdLUTw0aOBSheFlH3q4=";
     fetchSubmodules = true;
   };
 
