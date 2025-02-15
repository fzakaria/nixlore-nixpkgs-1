From: "Okko" <okko.contact@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hvm: 2.0.19 -> 2.0.22
Date: Sat, 15 Feb 2025 15:14:07 +0000
Message-ID: <382337.patch.c87dcd820cf9@nixpkgs.nixlore.dev>
In-Reply-To: <382337@nixpkgs.nixlore.dev>
References: <382337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382337/commits/c87dcd820cf9a5d50344fde10f9aab072c454234
X-GitHub-Login: Okkonen-GitHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hv/hvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hv/hvm/package.nix b/pkgs/by-name/hv/hvm/package.nix
index 071fbdf149b9..a6a9d39cb309 100644
--- a/pkgs/by-name/hv/hvm/package.nix
+++ b/pkgs/by-name/hv/hvm/package.nix
@@ -6,15 +6,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "hvm";
-  version = "2.0.19";
+  version = "2.0.22";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-+Cx+2v4JrQflDBaNZ9Fu8734Zr4rrgtnojUS4dkx7Ck=";
+    hash = "sha256-AD8mv47m4E6H8BVkxTExyhrR7VEnuB/KxnRl2puPnX4=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-HpQQLFb9vUAGIEKrkGKOfUUNALYGnKCR3/HqA+qvamw=";
+  cargoHash = "sha256-nLcT+o6xrxPmQqK7FQpCqTlxOOUA1FzqRGQIypcq4fo=";
 
   meta = with lib; {
     description = "Massively parallel, optimal functional runtime in Rust";
