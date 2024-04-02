From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: 2.9.8 -> 2.9.9
Date: Tue, 02 Apr 2024 22:10:48 +0000
Message-ID: <301068.patch.dbbef7ac35f4@nixpkgs.nixlore.dev>
In-Reply-To: <301068@nixpkgs.nixlore.dev>
References: <301068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301068/commits/dbbef7ac35f43bb8ec6d5403cd7cb3b3ed29998e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/argocd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
index 4e0563b29c5c..2e44c399192a 100644
--- a/pkgs/applications/networking/cluster/argocd/default.nix
+++ b/pkgs/applications/networking/cluster/argocd/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "argocd";
-  version = "2.9.8";
+  version = "2.9.9";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     rev = "v${version}";
-    hash = "sha256-+UTRujK1OsFozCNS9a0oTToUzfhGmyCbH+VhYQBGx5g=";
+    hash = "sha256-0enxW/X3T2V5hndbyVuHtFgl8ohdsseVTPrmgZbgR9M=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
