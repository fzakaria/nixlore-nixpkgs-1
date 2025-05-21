From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwlb: 0-unstable-2025-05-05 -> 0-unstable-2025-05-20
Date: Wed, 21 May 2025 01:41:29 +0000
Message-ID: <409252.patch.e64244bc8666@nixpkgs.nixlore.dev>
In-Reply-To: <409252@nixpkgs.nixlore.dev>
References: <409252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409252/commits/e64244bc86663f708538183cc977f827e584fb9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
index c864de7dafdb..78028b47f63d 100644
--- a/pkgs/by-name/dw/dwlb/package.nix
+++ b/pkgs/by-name/dw/dwlb/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "dwlb";
-  version = "0-unstable-2025-05-05";
+  version = "0-unstable-2025-05-20";
 
   src = fetchFromGitHub {
     owner = "kolunmi";
     repo = "dwlb";
-    rev = "efaef82d5ee390e478fba57b6300953f838803cd";
-    hash = "sha256-rkvJZKf5mB8Xxvab+i1jKUeNtuaA8wTd/pkL9lMhGi8=";
+    rev = "48dbe00bdb98a1ae6a0e60558ce14503616aa759";
+    hash = "sha256-S0jkoELkF+oEmXqiWZ8KJYtWAHEXR/Y93jl5yHgUuSM=";
   };
 
   nativeBuildInputs = [
