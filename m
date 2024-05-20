From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scdl: 2.7.7 -> 2.7.8
Date: Mon, 20 May 2024 20:54:27 +0000
Message-ID: <313234.patch.701d1ecc3ef5@nixpkgs.nixlore.dev>
In-Reply-To: <313234@nixpkgs.nixlore.dev>
References: <313234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313234/commits/701d1ecc3ef5cd6c3c1f03c0bdca759cf4368dae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/scdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/scdl/default.nix b/pkgs/tools/misc/scdl/default.nix
index 2637c892e03e..7c36f9ea994b 100644
--- a/pkgs/tools/misc/scdl/default.nix
+++ b/pkgs/tools/misc/scdl/default.nix
@@ -2,12 +2,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "scdl";
-  version = "2.7.7";
+  version = "2.7.8";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-/QQb8xbi0rv5dU3WFr/hm2BuM/iDZ2OhrGjuqsQMqdk=";
+    sha256 = "sha256-RGgJvAElt7CgV71Etv/a7m907vLWNLB1eEKjlI1vKzg=";
   };
 
   propagatedBuildInputs = with python3Packages; [
