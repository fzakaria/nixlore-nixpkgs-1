From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minikube: 1.34.0 -> 1.35.0
Date: Thu, 16 Jan 2025 02:28:42 +0000
Message-ID: <374193.patch.886344a5828b@nixpkgs.nixlore.dev>
In-Reply-To: <374193@nixpkgs.nixlore.dev>
References: <374193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374193/commits/886344a5828b929c1c28dba575447e0a273007e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/minikube/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
index a9638bd40ffe..fd56af7b70b0 100644
--- a/pkgs/applications/networking/cluster/minikube/default.nix
+++ b/pkgs/applications/networking/cluster/minikube/default.nix
@@ -16,9 +16,9 @@
 
 buildGoModule rec {
   pname = "minikube";
-  version = "1.34.0";
+  version = "1.35.0";
 
-  vendorHash = "sha256-gw5Ol7Gp26KyIaiMvwik8FJpABpMT86vpFnZnAJ6hhs=";
+  vendorHash = "sha256-4maMhaLwifuXhBxnkJXAcmRyoSXkIMACPRzEEKFBlDg=";
 
   doCheck = false;
 
@@ -26,7 +26,7 @@ buildGoModule rec {
     owner = "kubernetes";
     repo = "minikube";
     rev = "v${version}";
-    sha256 = "sha256-Z7x3MOQUF3a19X4SSiIUfSJ3xl3482eKH700m/9pqcU=";
+    sha256 = "sha256-1sIqtyjFm7xgDL0kqy7enJ+pZ3vKkKvpfNJA0pLtd1A=";
   };
   postPatch =
     (lib.optionalString (withQemu && stdenv.hostPlatform.isDarwin) ''
