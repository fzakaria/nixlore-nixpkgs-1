From: "booniepepper" <justin@so.dang.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigi: 3.6.1 -> 3.6.2
Date: Sun, 15 Oct 2023 11:01:07 +0000
Message-ID: <261192.patch.a7b80e3237d2@nixpkgs.nixlore.dev>
In-Reply-To: <261192@nixpkgs.nixlore.dev>
References: <261192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261192/commits/a7b80e3237d29d575540ad8689d057766aa0b785
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sigi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/sigi/default.nix b/pkgs/applications/misc/sigi/default.nix
index 075bad8801c7..9f2b376acb34 100644
--- a/pkgs/applications/misc/sigi/default.nix
+++ b/pkgs/applications/misc/sigi/default.nix
@@ -2,14 +2,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sigi";
-  version = "3.6.1";
+  version = "3.6.2";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "sha256-UL4V/5XvqaqO4R2ievw379D/rzHf/ITgvG3BcSbMeTQ=";
+    sha256 = "sha256-vuAtTygRIUJG+gtBF3hA9HxlzJ06vPkvkaolzcZ7IT8=";
   };
 
-  cargoSha256 = "sha256-wzTUK4AvJmBK7LX7CLCAeAXLDxMJA/3qs/KT1+pMaoI=";
+  cargoSha256 = "sha256-uD8rOxWVMes/nhGN2DApoCklv5w9ab8S4jOnMg1k4KM=";
   nativeBuildInputs = [ installShellFiles ];
 
   # In case anything goes wrong.
