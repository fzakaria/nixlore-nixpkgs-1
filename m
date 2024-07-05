From: "Sergey Yakovlev" <selfuryon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kcl: 0.8.9 -> 0.9.0
Date: Fri, 05 Jul 2024 15:29:57 +0000
Message-ID: <324842.patch.3488abbbd018@nixpkgs.nixlore.dev>
In-Reply-To: <324842@nixpkgs.nixlore.dev>
References: <324842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324842/commits/3488abbbd0182fe4ec51d06475fc3888671d11e2
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
index 6c02da1f986f..1c416e588d71 100644
--- a/pkgs/by-name/kc/kcl/package.nix
+++ b/pkgs/by-name/kc/kcl/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule rec {
   pname = "kcl";
-  version = "0.8.9";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "kcl-lang";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-slU3n7YCV5VfvXArzlcITb9epdu/gyXlAWq9KLjGdJA=";
+    hash = "sha256-zkVUTCUn4dNEN0j/IWV4LBF3BMWjaeUC0Ku8rMZFo8M=";
   };
 
-  vendorHash = "sha256-Xv8Tfq9Kb1xGFCWZQwBFDX9xZW9j99td/DUb7jBtkpE=";
+  vendorHash = "sha256-9YevhWL1sdrwjG7vhDfBf/o60OK/CvccSd0KibAiiyk=";
 
   ldflags = [
     "-w -s"
