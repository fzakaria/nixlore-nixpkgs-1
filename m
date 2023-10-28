From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: 1.27.1 -> 1.27.7
Date: Sat, 28 Oct 2023 13:30:02 +0000
Message-ID: <263966.patch.cd0f7869b4eb@nixpkgs.nixlore.dev>
In-Reply-To: <263966@nixpkgs.nixlore.dev>
References: <263966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263966/commits/cd0f7869b4eb635b04776af75d3e307ebd88da78
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index dff0eb145fdc..c09eade327a9 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -20,13 +20,13 @@
 
 buildGoModule rec {
   pname = "kubernetes";
-  version = "1.27.1";
+  version = "1.27.7";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     rev = "v${version}";
-    hash = "sha256-0Wxj+Qxf9q6pIZiYLdIIhZP7n3MHvCZ560tl5AiO+QE=";
+    hash = "sha256-FyUgGjXZKgaqdxZNZQlbcbHQZFy+cPp8zRroQo/pJu4=";
   };
 
   vendorHash = null;
