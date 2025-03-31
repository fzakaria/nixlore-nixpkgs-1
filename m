From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2024-10-12 -> 3.52.1-unstable-2025-03-23
Date: Mon, 31 Mar 2025 07:13:44 +0000
Message-ID: <394824.patch.1ce315b7dfeb@nixpkgs.nixlore.dev>
In-Reply-To: <394824@nixpkgs.nixlore.dev>
References: <394824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394824/commits/1ce315b7dfeb8db2a41df9ebea9a488a18a58171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index 87b5fd6149ac..d160d76cdbba 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2024-10-12";
+  version = "3.52.1-unstable-2025-03-23";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "cef0076e1d4d29c1887c51786eb588503657b907";
+    rev = "9acf74d0ccca4aff85c8698cdd49ad964128e7d1";
     fetchSubmodules = true;
-    hash = "sha256-FOsgmM+i++t2MZiJTKV0Et8KXKDKQoFop67P6DdW1EY=";
+    hash = "sha256-mdA3a3VS0oDt1Y4n/KPzXUVq/ldyvpJjMtkv9i5w1Jg=";
   };
 
   propagatedBuildInputs = with python3Packages; [
