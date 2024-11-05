From: "Mathieu St-Louis" <matfino+gh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] testkube: removed with lib + added mathstlouis as maintainer
Date: Tue, 05 Nov 2024 03:21:02 +0000
Message-ID: <353751.patch.8b389a095b1c@nixpkgs.nixlore.dev>
In-Reply-To: <353751@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751/commits/8b389a095b1cc04db34d2f6f0e5e524270ba7e04
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index 4f4e411f5537..11990a86012a 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -26,11 +26,11 @@ buildGoModule rec {
   doCheck = false;
   subPackages = [ "cmd/kubectl-testkube" ];
 
-  meta = with lib; {
+  meta = {
     description = "Kubernetes-native framework for test definition and execution";
     homepage = "https://github.com/kubeshop/testkube/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "kubectl-testkube";
-    maintainers = with maintainers; [ ];
+    maintainers = with lib.maintainers; [ mathstlouis ];
   };
 }
