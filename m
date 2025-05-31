From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrsh: 0-unstable-2025-04-18 -> 0-unstable-2025-05-23
Date: Sat, 31 May 2025 08:37:21 +0000
Message-ID: <412618.patch.319c0fd671a4@nixpkgs.nixlore.dev>
In-Reply-To: <412618@nixpkgs.nixlore.dev>
References: <412618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412618/commits/319c0fd671a40c5dd32a13767c412695a37ef025
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
index c514e25ccfe8..863e2e579853 100644
--- a/pkgs/by-name/xr/xrsh/package.nix
+++ b/pkgs/by-name/xr/xrsh/package.nix
@@ -10,15 +10,15 @@
 
 stdenv.mkDerivation {
   pname = "xrsh";
-  version = "0-unstable-2025-04-18";
+  version = "0-unstable-2025-05-23";
 
   src = fetchFromGitea {
     fetchSubmodules = true;
     domain = "codeberg.org";
     owner = "xrsh";
     repo = "xrsh";
-    rev = "f9ca00efb864447ceac94d3e8134a7ed4c41a590";
-    hash = "sha256-2nGG6B+uW2QEdIjg8NXQjtbIQu+1hhOSKeHFQenc6eI=";
+    rev = "ab5efe4a337459886394b9c13550a543c4c4ae25";
+    hash = "sha256-ERGy/xvh2S8ivSDdOap5NEE13cQm+JAa5h/CqN4j8Ws=";
   };
 
   dontBuild = true;
