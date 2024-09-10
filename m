From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publicsuffix-list: 0-unstable-2024-08-21 -> 0-unstable-2024-09-10
Date: Tue, 10 Sep 2024 12:54:37 +0000
Message-ID: <341003.patch.64bbfed55e05@nixpkgs.nixlore.dev>
In-Reply-To: <341003@nixpkgs.nixlore.dev>
References: <341003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341003/commits/64bbfed55e056ce168e3f2f8df01bb600e8ee034
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/publicsuffix-list/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/publicsuffix-list/default.nix b/pkgs/data/misc/publicsuffix-list/default.nix
index 3a46cc980bc3..d12c615487ad 100644
--- a/pkgs/data/misc/publicsuffix-list/default.nix
+++ b/pkgs/data/misc/publicsuffix-list/default.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "publicsuffix-list";
-  version = "0-unstable-2024-08-21";
+  version = "0-unstable-2024-09-10";
 
   src = fetchFromGitHub {
     owner = "publicsuffix";
     repo = "list";
-    rev = "30c3fc2db5ec0ecbc2efbb798b12459e9a22fffd";
-    hash = "sha256-RmSlBl6lHFFvEEG2rsnwMpF9X8tv0VhPwhnke4UxUmA=";
+    rev = "fbcc4c495e8aed1fe0e90156e6b3796556eb6978";
+    hash = "sha256-L6TepLI91IWImX453GO8VNSSle75f0H1IZbFr2qepDA=";
   };
 
   dontBuild = true;
