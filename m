From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-unstable: 2024-11-18 -> 2024-12-06
Date: Sat, 07 Dec 2024 10:08:41 +0000
Message-ID: <362750.patch.3042bd00fd3f@nixpkgs.nixlore.dev>
In-Reply-To: <362750@nixpkgs.nixlore.dev>
References: <362750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362750/commits/3042bd00fd3f9b9e8f5c91744a937a6dcb7f25b9
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 98f3c2a961e3..96d8d63c88b1 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -43,12 +43,12 @@
 # clang consume much less RAM than GCC
 clangStdenv.mkDerivation rec {
   pname = "openscad-unstable";
-  version = "2024-11-18";
+  version = "2024-12-06";
   src = fetchFromGitHub {
     owner = "openscad";
     repo = "openscad";
-    rev = "d65040e820ace5685554c40a7e584125b7df409e";
-    hash = "sha256-dIZhye1tycDMpJxjIUPioeTah2XS95jkr8HgGgZc5CU=";
+    rev = "fd3f465aa01b06f96c78ad525654390a83272d5e";
+    hash = "sha256-B03fEKY9dkB+zFcTsuGzZYe7V5eR5h8vp+EceNk4ZtY=";
     fetchSubmodules = true;  # Only really need sanitizers-cmake and MCAD
   };
 
