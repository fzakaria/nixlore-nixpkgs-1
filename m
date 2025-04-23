From: "Andreas Fehn" <fehnomenal@fehn.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broot: 1.46.0 -> 1.46.3
Date: Wed, 23 Apr 2025 15:33:04 +0000
Message-ID: <401155.patch.d14122c6361f@nixpkgs.nixlore.dev>
In-Reply-To: <401155@nixpkgs.nixlore.dev>
References: <401155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401155/commits/d14122c6361f098636853dff1059e88169fe71e7
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index a30c2cbcdec4..4a17c10874ff 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "broot";
-  version = "1.46.0";
+  version = "1.46.3";
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "broot";
     rev = "v${version}";
-    hash = "sha256-m7TG3Bxqp87g9GPijy+daP4nYgCJkTmC95U+DgUcWGM=";
+    hash = "sha256-MfBlJ7SokBKkAkmBSj4NsE2hKVqYeGN3z/xiq2VK3vU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-elpzGgF9o7iV2YaQFFqQ9jafEuYVPImC808MWWFZ4gw=";
+  cargoHash = "sha256-QJJxZDRJZkg/A1NjTBj7KpcfO8VUnXXcJT9knguAf/g=";
 
   nativeBuildInputs = [
     installShellFiles
