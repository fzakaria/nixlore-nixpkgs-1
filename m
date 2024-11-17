From: "Henrik Willer" <git@hwiller.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matugen: 2.4.0 -> 2.4.1
Date: Sun, 17 Nov 2024 21:52:32 +0000
Message-ID: <356816.patch.d685a71db11d@nixpkgs.nixlore.dev>
In-Reply-To: <356816@nixpkgs.nixlore.dev>
References: <356816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356816/commits/d685a71db11d328764e280c9791e92422fab3943
X-GitHub-Login: henrikwiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/InioX/matugen/blob/refs/tags/v2.4.1/CHANGELOG.md
---
 pkgs/by-name/ma/matugen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matugen/package.nix b/pkgs/by-name/ma/matugen/package.nix
index aa695fa23100..b7e943c30714 100644
--- a/pkgs/by-name/ma/matugen/package.nix
+++ b/pkgs/by-name/ma/matugen/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "matugen";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "InioX";
     repo = "matugen";
     rev = "refs/tags/v${version}";
-    hash = "sha256-l623fIVhVCU/ylbBmohAtQNbK0YrWlEny0sC/vBJ+dU=";
+    hash = "sha256-+UibbVz5CTisKMms/5VXGe39FYr56qzaEtX4TWQPkjk=";
   };
 
-  cargoHash = "sha256-FwQhhwlldDskDzmIOxhwRuUv8NxXCxd3ZmOwqcuWz64=";
+  cargoHash = "sha256-/SUbmgdCy+3qpmu+cpNV+D/39jZ4jOzxgXegCHk9pHc=";
 
   meta = {
     description = "Material you color generation tool";
