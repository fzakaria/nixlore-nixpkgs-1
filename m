From: "William G Underwood" <42812654+WGUNDERWOOD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tex-fmt: 0.5.2 -> 0.5.3
Date: Tue, 29 Apr 2025 15:10:38 +0000
Message-ID: <402849.patch.285ac638dfad@nixpkgs.nixlore.dev>
In-Reply-To: <402849@nixpkgs.nixlore.dev>
References: <402849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402849/commits/285ac638dfad05a46ad4c7a1f8548f4d8a31f5ec
X-GitHub-Login: WGUNDERWOOD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tex-fmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tex-fmt/package.nix b/pkgs/by-name/te/tex-fmt/package.nix
index 58f6b21a2eca..24482f82082c 100644
--- a/pkgs/by-name/te/tex-fmt/package.nix
+++ b/pkgs/by-name/te/tex-fmt/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tex-fmt";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "WGUNDERWOOD";
     repo = "tex-fmt";
     tag = "v${version}";
-    hash = "sha256-3kRtBfIT6QcdZ1+h2WwvxsAv/UJLtwSodF5zvCUDbHQ=";
+    hash = "sha256-gBDZeBR1zvVQgpjVh94awTB1TREnGThwIQG2fLm05po=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-4kx3co9doFYD9SjJhL17hgf6ll4niKnF57evv/eNeM0=";
+  cargoHash = "sha256-YeAbDH/ePUQYtp3aQP+SmkXhZY6NopPTmEwvTFuBnks=";
 
   nativeBuildInputs = [ installShellFiles ];
 
