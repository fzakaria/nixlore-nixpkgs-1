From: "SailorSnoW" <sailorsnow@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamrip: 2.0.5 -> 2.0.5-unstable-2025-01-05
Date: Sun, 09 Mar 2025 15:09:02 +0000
Message-ID: <388446.patch.923c36a9dff0@nixpkgs.nixlore.dev>
In-Reply-To: <388446@nixpkgs.nixlore.dev>
References: <388446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388446/commits/923c36a9dff0923062d335bb2c553084bb43f9e1
X-GitHub-Login: SailorSnoW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamrip/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/streamrip/package.nix b/pkgs/by-name/st/streamrip/package.nix
index 5f264606e8a4..e8ea27bf7348 100644
--- a/pkgs/by-name/st/streamrip/package.nix
+++ b/pkgs/by-name/st/streamrip/package.nix
@@ -6,16 +6,16 @@
   ffmpeg,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "streamrip";
-  version = "2.0.5";
+  version = "2.0.5-unstable-2025-01-05";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nathom";
     repo = "streamrip";
-    rev = "v${version}";
-    hash = "sha256-KwMt89lOPGt6nX7ywliG/iAJ1WnG0CRPwhAVlPR85q0=";
+    rev = "45252651eceeee73b734452ae4e0a9e26de55ca0";
+    hash = "sha256-wd5H4eJMIj6SiURkpmwHdyIEMF1cytzBtGtaZgVc/+Q=";
   };
 
   patches = [
