From: =?utf-8?b?UMOpdGVyIEJvaG5lciAoeHp2Zik=?= <peter@bohner.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg-pferd: 3.5.1 -> 3.5.2
Date: Mon, 15 Apr 2024 06:45:00 +0000
Message-ID: <304197.patch.e5f757e73a11@nixpkgs.nixlore.dev>
In-Reply-To: <304197@nixpkgs.nixlore.dev>
References: <304197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304197/commits/e5f757e73a11d16a1df10e080bf69c1a245a0b56
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is necessary for PFERD to work with ILIAS v8.
---
 pkgs/tools/misc/pferd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
index 5875035955ec..260ba3de5650 100644
--- a/pkgs/tools/misc/pferd/default.nix
+++ b/pkgs/tools/misc/pferd/default.nix
@@ -5,14 +5,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pferd";
-  version = "3.5.1";
+  version = "3.5.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Garmelon";
     repo = "PFERD";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-NNQ7yB0JPVDSWMNxkpvEK/meLa3Db78qxUDDTJa6YgM=";
+    sha256 = "sha256-qN4GtQhiQpXZIagtphcn+oSYXroA9kk7E34IKoKMu7c=";
   };
 
   nativeBuildInputs = with python3Packages; [
