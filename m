From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pciutils: 3.13.0 -> 3.14.0
Date: Mon, 23 Jun 2025 05:41:19 +0000
Message-ID: <419167.patch.19c33d60c6a7@nixpkgs.nixlore.dev>
In-Reply-To: <419167@nixpkgs.nixlore.dev>
References: <419167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419167/commits/19c33d60c6a71a6b79d53f914a1c425469006290
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/pciutils/pciutils/compare/v3.13.0...v3.14.0
---
 pkgs/by-name/pc/pciutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pciutils/package.nix b/pkgs/by-name/pc/pciutils/package.nix
index 8224369d0992..d91fa4c6e8ad 100644
--- a/pkgs/by-name/pc/pciutils/package.nix
+++ b/pkgs/by-name/pc/pciutils/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pciutils";
-  version = "3.13.0"; # with release-date database
+  version = "3.14.0"; # with release-date database
 
   src = fetchFromGitHub {
     owner = "pciutils";
     repo = "pciutils";
     rev = "v${version}";
-    hash = "sha256-buhq7SN6eH+sckvT5mJ8eP4C1EP/4CUFt3gooJohJW0=";
+    hash = "sha256-8wSvu8BGzETD1RfwL6/DfSCZcmuj1I+zNH033f48qNQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
