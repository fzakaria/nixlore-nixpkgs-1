From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] openbugs: update homepage
Date: Sat, 04 Jan 2025 18:27:15 +0000
Message-ID: <370930.patch.c7f3222921fb@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/c7f3222921fbcc0ed8af5af819a92ce761329c21
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/machine-learning/openbugs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
index 926188b41815..52055a7b32e3 100644
--- a/pkgs/applications/science/machine-learning/openbugs/default.nix
+++ b/pkgs/applications/science/machine-learning/openbugs/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Software package for performing Bayesian analysis and simulation using Markov Chain Monte Carlo";
-    homepage = "https://www.mrc-bsu.cam.ac.uk/software/bugs/openbugs/";
+    homepage = "https://github.com/jsta/openbugs/";
     changelog = "https://github.com/jsta/openbugs/blob/master/ChangeLog";
     platforms = [ "i686-linux" "x86_64-linux" ];
     license = licenses.gpl3Only;
