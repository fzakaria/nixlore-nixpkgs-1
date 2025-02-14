From: "cameronfyfe" <cameron.j.fyfe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] present-cli: 0.2.2 -> 0.2.3
Date: Fri, 14 Feb 2025 18:39:16 +0000
Message-ID: <382112.patch.9da02a42615d@nixpkgs.nixlore.dev>
In-Reply-To: <382112@nixpkgs.nixlore.dev>
References: <382112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382112/commits/9da02a42615dcf1564ce4c90df6e02e1883df66e
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/terror/present/compare/0.2.2...43c10253dc31038614eba5824588dbf2716212d6
---
 pkgs/by-name/pr/present-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/present-cli/package.nix b/pkgs/by-name/pr/present-cli/package.nix
index 1898477156fb..0478be4bc8dd 100644
--- a/pkgs/by-name/pr/present-cli/package.nix
+++ b/pkgs/by-name/pr/present-cli/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "present";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "terror";
     repo = pname;
-    rev = version;
-    sha256 = "+kCHe84ikdCLd7j5YwP2j3xz+XTzzo/kLy+b9YUFDnI=";
+    rev = "43c10253dc31038614eba5824588dbf2716212d6A";
+    sha256 = "aMy8Qn1kUM7jmvD9nGjBk1XXQF1rTLfnPDJOh9d4uIg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-NZUxgS4iCmXsQa2bOdFiw7EqAAT22bgJjYaDZjJgL6I=";
+  cargoHash = "sha256-rLLhZL8WQs68+nwCrJ9Dej3T1JU9t+ZrBhSMxAdOfbw=";
 
   # required for tests
   postPatch = ''
