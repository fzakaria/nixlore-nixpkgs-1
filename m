From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartube-yt-dlp: 2.5.059 -> 2.5.062
Date: Thu, 12 Dec 2024 08:59:22 +0000
Message-ID: <364518.patch.252c7963b1e9@nixpkgs.nixlore.dev>
In-Reply-To: <364518@nixpkgs.nixlore.dev>
References: <364518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364518/commits/252c7963b1e9351a87656ac52d71b86e15d261fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/tartube/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/tartube/default.nix b/pkgs/applications/video/tartube/default.nix
index 2b8354dfc37c..e27afecd48b5 100644
--- a/pkgs/applications/video/tartube/default.nix
+++ b/pkgs/applications/video/tartube/default.nix
@@ -15,13 +15,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "tartube";
-  version = "2.5.059";
+  version = "2.5.062";
 
   src = fetchFromGitHub {
     owner = "axcore";
     repo = "tartube";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-PNBmBzoPxbOsBeBmARVq3x/lA0kSQDWp8N96UB6GSV0=";
+    tag = "v${version}";
+    sha256 = "sha256-AtyqSapX8M8PUGeOiC2WFgs0nPgosT7UcbTHejIfwhc=";
   };
 
   nativeBuildInputs = [
