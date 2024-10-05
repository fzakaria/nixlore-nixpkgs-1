From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hof: 0.6.9-beta.1 -> 0.6.9
Date: Sat, 05 Oct 2024 22:06:00 +0000
Message-ID: <346747.patch.823adf6a2eb8@nixpkgs.nixlore.dev>
In-Reply-To: <346747@nixpkgs.nixlore.dev>
References: <346747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346747/commits/823adf6a2eb8428593b3594bb7068ad6250ea968
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hofstadter-io/hof/compare/v0.6.9-beta.1...v0.6.9
---
 pkgs/by-name/ho/hof/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
index d5ca54ea5beb..d82299492db1 100644
--- a/pkgs/by-name/ho/hof/package.nix
+++ b/pkgs/by-name/ho/hof/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule rec {
   pname = "hof";
-  version = "0.6.9-beta.1";
+  version = "0.6.9";
 
   src = fetchFromGitHub {
     owner = "hofstadter-io";
     repo = "hof";
     rev = "v${version}";
-    hash = "sha256-4yVP6DRHrsp52VxBhr7qppPhInYEsvPbIfxxQcRwHTw=";
+    hash = "sha256-okY+CkPnlndy5H4M1+T1CY21+63+KPBinHoa5+8kQ2M=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-cDUcYwcxPn+9TEP5lhVJXofijCZX94Is+Qt41PqUgjI=";
+  vendorHash = "sha256-SmUEVWIyV6k5Lu5zeKGqpij3zUNRZQmIgtf8/Hf7UUs=";
 
   subPackages = [ "./cmd/hof/main.go" ];
 
