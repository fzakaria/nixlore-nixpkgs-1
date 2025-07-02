From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.3.0 -> 1.5.0
Date: Wed, 02 Jul 2025 16:31:03 +0000
Message-ID: <421838.patch.0d3a50aad385@nixpkgs.nixlore.dev>
In-Reply-To: <421838@nixpkgs.nixlore.dev>
References: <421838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421838/commits/0d3a50aad3857e9d0f73373b40c697aab4ee2518
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 5422fb1d4a5e..df8cfc7eeb92 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "oxlint";
-  version = "1.3.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${version}";
-    hash = "sha256-+K8hc6uU/p/hT3bkaGPZpVcK9itSGJM9Mdhfw3DSZJw=";
+    hash = "sha256-tSbphp04uh/KjnieyJ6JNIj4VUDl6jiHo0m90P1/XwA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-D0YEodCzBpf7g3VnKyydEDtjzGUu+XsGc2BpXU4CR6Q=";
+  cargoHash = "sha256-Jxj+uQgFbZdzJM1sAu3GU3uXcKOd7RyRxc46eL12qoc=";
 
   buildInputs = [
     rust-jemalloc-sys
