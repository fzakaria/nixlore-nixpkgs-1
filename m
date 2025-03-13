From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvmm: 0-unstable-2024-10-19 -> 0-unstable-2025-03-13
Date: Thu, 13 Mar 2025 16:35:10 +0000
Message-ID: <389546.patch.e12058c533e9@nixpkgs.nixlore.dev>
In-Reply-To: <389546@nixpkgs.nixlore.dev>
References: <389546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389546/commits/e12058c533e905d899254b09f4b9bad7842317f4
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvmm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openvmm/package.nix b/pkgs/by-name/op/openvmm/package.nix
index 2f63584b0f1c..3cc2e402a036 100644
--- a/pkgs/by-name/op/openvmm/package.nix
+++ b/pkgs/by-name/op/openvmm/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "openvmm";
-  version = "0-unstable-2024-10-19";
+  version = "0-unstable-2025-03-13";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "openvmm";
-    rev = "2e5acb8ab89b75d6ff59d537e9f21445d830386d";
-    hash = "sha256-Fi5hDFV2SfpqJjXSc7YwlNDnoL5TTgiqmFMt+ls2Uu4=";
+    rev = "047fde8a2b3eec17a46203fbc54ce7f3aa9b4dfd";
+    hash = "sha256-w6MxJVm5/ABU04MZUCSjzHVZLXQIsOVCIJZkHOfxQC0=";
   };
 
   separateDebugInfo = true;
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage {
     openssl
   ];
 
-  cargoHash = "sha256-6ciIbLc/L54Rhhf/IOnv63vUlqoXPi087taw6MY80HA=";
+  cargoHash = "sha256-u0E09yFssd71wUS1BD766ztDImauu90T/jIWOb2v0mE=";
   useFetchCargoVendor = true;
 
   meta = with lib; {
