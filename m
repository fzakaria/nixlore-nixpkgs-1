From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oama: 0.13.3 -> 0.14
Date: Wed, 12 Jun 2024 08:06:30 +0000
Message-ID: <319267.patch.946aac85464e@nixpkgs.nixlore.dev>
In-Reply-To: <319267@nixpkgs.nixlore.dev>
References: <319267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319267/commits/946aac85464ea2273fb3531df86a3396c3d8f291
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
index 32e2ad210fb9..9ae95c58dc25 100644
--- a/pkgs/by-name/oa/oama/package.nix
+++ b/pkgs/by-name/oa/oama/package.nix
@@ -11,13 +11,13 @@ let
 in
 haskellPackages.mkDerivation rec {
   pname = "oama";
-  version = "0.13.3";
+  version = "0.14";
 
   src = fetchFromGitHub {
     owner = "pdobsan";
     repo = pname;
     rev = version;
-    hash = "sha256-6/Bx8CwBhpjHBVWT5XqrPDVIKAq/hNwo2oildl513UI=";
+    hash = "sha256-ADtXgGq0h5wUiCGavHXGnPYsGjwxqrnD6NsSCA2bsME=";
   };
 
   isLibrary = false;
