From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psst: 0-unstable-2025-04-18 -> 0-unstable-2025-04-20
Date: Sun, 27 Apr 2025 14:25:26 +0000
Message-ID: <402301.patch.92c7ce12f571@nixpkgs.nixlore.dev>
In-Reply-To: <402301@nixpkgs.nixlore.dev>
References: <402301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402301/commits/92c7ce12f571f230dddf439ad34308014ddc3fc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psst/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index 7e4b008f94bf..af702e84d0a5 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -33,13 +33,13 @@ let
 in
 rustPlatform.buildRustPackage {
   pname = "psst";
-  version = "0-unstable-2025-04-18";
+  version = "0-unstable-2025-04-20";
 
   src = fetchFromGitHub {
     owner = "jpochyla";
     repo = "psst";
-    rev = "062ed4bca8119ec77a8e50e5d6b71281356f2642";
-    hash = "sha256-xYGGfbuxKb42kGOSbGsQCs6SNPreW4k6/SfpVXx8t5E=";
+    rev = "86169f8b05c1b3502261cfe1fae9af2487b8f1bb";
+    hash = "sha256-BkGoaYflCTiElTj47r2j/ngUrZ9wIe0q4pl+zhoattA=";
   };
 
   useFetchCargoVendor = true;
