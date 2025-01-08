From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pym3u8downloader: 0.1.5 -> 0.1.8
Date: Wed, 08 Jan 2025 14:40:38 +0000
Message-ID: <372153.patch.4941d21d074f@nixpkgs.nixlore.dev>
In-Reply-To: <372153@nixpkgs.nixlore.dev>
References: <372153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372153/commits/4941d21d074ffe95f9b7f9af8ac78e78a69ef949
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pym3u8downloader/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pym3u8downloader/default.nix b/pkgs/development/python-modules/pym3u8downloader/default.nix
index ff3ee2998537..e144e3a1e29a 100644
--- a/pkgs/development/python-modules/pym3u8downloader/default.nix
+++ b/pkgs/development/python-modules/pym3u8downloader/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pym3u8downloader";
-  version = "0.1.5";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coldsofttech";
     repo = "pym3u8downloader";
-    rev = version;
-    hash = "sha256-Kcvtl4jP2pSiETTKUmuiBsysxaFfd4K/E2/nXY8Vlw8=";
+    tag = version;
+    hash = "sha256-VfNzHysvEVUNx8OK28v2l3QYTMn0ydE/LH+DBXpLfE8=";
   };
 
   build-system = [ setuptools ];
