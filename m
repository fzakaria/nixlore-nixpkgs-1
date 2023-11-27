From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.unstable: fix patch name related to rapidcheck shared library
Date: Mon, 27 Nov 2023 08:43:27 +0000
Message-ID: <270377.patch.79d09979cf2b@nixpkgs.nixlore.dev>
In-Reply-To: <270377@nixpkgs.nixlore.dev>
References: <270377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270377/commits/79d09979cf2bfad6cf3d49094e07e30cfb2d6b36
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index aeb2a182336e..10fcaf9717a9 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -115,7 +115,7 @@ let
 
   patch-rapidcheck-shared = fetchpatch2 {
     # https://github.com/NixOS/nix/pull/9431
-    name = "fix-requires-non-existing-output.patch";
+    name = "fix-missing-librapidcheck.patch";
     url = "https://github.com/NixOS/nix/commit/46131567da96ffac298b9ec54016b37114b0dfd5.patch";
     hash = "sha256-lShYxYKRDWwBqCysAFmFBudhhAL1eendWcL8sEFLCGg=";
   };
