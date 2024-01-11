From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dufs: 0.38.0 -> 0.39.0
Date: Thu, 11 Jan 2024 11:30:13 +0000
Message-ID: <280259.patch.f3c6e1f8e737@nixpkgs.nixlore.dev>
In-Reply-To: <280259@nixpkgs.nixlore.dev>
References: <280259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280259/commits/f3c6e1f8e737bdcc7c6ff7214cbf4ae3bf8df9a7
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigoden/dufs/compare/v0.38.0...v0.39.0
Changelog: https://github.com/sigoden/dufs/blob/v0.39.0/CHANGELOG.md
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/servers/http/dufs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/dufs/default.nix b/pkgs/servers/http/dufs/default.nix
index 3a88f72ae03d..ea66178f1216 100644
--- a/pkgs/servers/http/dufs/default.nix
+++ b/pkgs/servers/http/dufs/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "dufs";
-  version = "0.38.0";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "dufs";
     rev = "v${version}";
-    hash = "sha256-YPEJP+RdGxEMVRoDohxGiOkOMmWLhlBrkr+T+zcST5g=";
+    hash = "sha256-wbJpMKn9y6fij1C2/pI2vxnU9LHingrnVWtMZQYMUKo=";
   };
 
-  cargoHash = "sha256-Dia0/yV2rsUx0Mfd2rQkNh7QB+dZubudcoyfMmeaxx8=";
+  cargoHash = "sha256-AEae0Lpg+0UcS9ie6/Kvwdhn4I4R86/71oidcJNmuD0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
