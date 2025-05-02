From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smlfmt: 1.1.0 -> 1.2.0
Date: Fri, 02 May 2025 19:00:28 +0000
Message-ID: <403717.patch.b6d01940dbb1@nixpkgs.nixlore.dev>
In-Reply-To: <403717@nixpkgs.nixlore.dev>
References: <403717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403717/commits/b6d01940dbb13b4412473dd42696cac251e8c968
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smlfmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smlfmt/package.nix b/pkgs/by-name/sm/smlfmt/package.nix
index 6eed84bd0bb5..cfe0692d79ec 100644
--- a/pkgs/by-name/sm/smlfmt/package.nix
+++ b/pkgs/by-name/sm/smlfmt/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "smlfmt";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "shwestrick";
     repo = "smlfmt";
     rev = "v${version}";
-    hash = "sha256-qwhYOZrck028NliPDnqFZel3IxopQzouhHq6R7DkfPE=";
+    hash = "sha256-QdpEsypkCzR/OwllKFLjz3/JvzV0OlGiqXUnS7iGD5A=";
   };
 
   nativeBuildInputs = [ mlton ];
