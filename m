From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] docs: Remove redundant line
Date: Mon, 30 Jun 2025 15:14:39 +0000
Message-ID: <421273.patch.4f26a82c0916@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/4f26a82c0916376c32729e7ad0920e4bcd0e4ee3
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 90f8fd333189..bbeef0e150ac 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -109,7 +109,6 @@ stdenv.mkDerivation rec {
     libX11
   ];
 
-  # Raw list from: (auto-)patchelf [--print-needed] ${electron}.bin
   # Manually tuned using: auto-patchelf --paths . --libs <space-separated-lib-paths>
   # Paths obtained using: `nix path-lib ./#`, and brace-expansions, printf of bash
 
