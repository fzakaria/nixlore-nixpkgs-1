From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2025-02-04 -> 0-unstable-2025-02-18
Date: Wed, 19 Feb 2025 15:58:56 +0000
Message-ID: <383416.patch.5e8040f097c8@nixpkgs.nixlore.dev>
In-Reply-To: <383416@nixpkgs.nixlore.dev>
References: <383416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383416/commits/5e8040f097c8e4071d89d220658ddf5f42ccd320
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/crosvm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
index 757a02254a41..baa59e05a8cb 100644
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ b/pkgs/applications/virtualization/crosvm/default.nix
@@ -21,19 +21,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "crosvm";
-  version = "0-unstable-2025-02-04";
+  version = "0-unstable-2025-02-18";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "d8e0f16c287b962505c8746c3be08323492186c9";
-    hash = "sha256-kiWYJLtQK9RWWRCHdVAVNcZhb4NPcLd1KIQKe3xZH+A=";
+    rev = "10d2f33440475cb1a96eba1dc27c59c8b57b68bd";
+    hash = "sha256-FUTscDaqRgsabLcYq/fny3qXtBiwRRf8RVQBmDUyYrY=";
     fetchSubmodules = true;
   };
 
   separateDebugInfo = true;
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-ZXJQust+NOWU70HUNIze6W1xKG+aCig0keK5HXv1D7w=";
+  cargoHash = "sha256-hkDfqNoDn0TSvnQ2eVYEeB+f+JAnPI7BVcQBd9sjYzk=";
 
   nativeBuildInputs = [
     pkg-config
