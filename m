From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radio-cli: 2.3.1 -> 2.3.2
Date: Tue, 18 Mar 2025 10:08:51 +0000
Message-ID: <390912.patch.92f86b43c210@nixpkgs.nixlore.dev>
In-Reply-To: <390912@nixpkgs.nixlore.dev>
References: <390912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390912/commits/92f86b43c210cbfcdbdf66d36fed92c66d903460
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radio-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radio-cli/package.nix b/pkgs/by-name/ra/radio-cli/package.nix
index b1ac0abe6754..8b976f7eae84 100644
--- a/pkgs/by-name/ra/radio-cli/package.nix
+++ b/pkgs/by-name/ra/radio-cli/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "radio-cli";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "margual56";
     repo = "radio-cli";
     rev = "v${version}";
-    hash = "sha256-XN0IzU7+V0zUUXfOygWrZXQX09IEpVo2Rhwfv+Lny/E=";
+    hash = "sha256-De/3tkvHf8dp04A0hug+aCbiXUc+XUYeHWYOiJ/bac0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-RZRddbXpMA1iQs5/4OwffoBrAh0oc/yFueGmvZDxRMA=";
+  cargoHash = "sha256-mxSlyQpMzLbiIbcVQUILHDyLsCf/9fanX9/yf0hyXHA=";
 
   buildInputs = [ openssl ];
 
