From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] mcaimi-st: 0-unstable-2021-08-30 -> 0-unstable-2025-03-12
Date: Sat, 12 Jul 2025 16:26:59 +0000
Message-ID: <424634.patch.b3cb8b7372aa@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/b3cb8b7372aade4f8dcd7dc048279e8b0dcb8450
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcaimi-st/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
index 3d09c7b795a3..0e82a0f8e3b1 100644
--- a/pkgs/by-name/mc/mcaimi-st/package.nix
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "mcaimi-st";
-  version = "0-unstable-2021-08-30";
+  version = "0-unstable-2025-03-12";
 
   src = fetchFromGitHub {
     owner = "mcaimi";
     repo = "st";
-    rev = "1a8cad03692ee6d32c03a136cdc76bdb169e15d8";
-    hash = "sha256-xyVEvD8s1J9Wj9NB4Gg+0ldvde7M8IVpzCOTttC1IY0=";
+    rev = "f1ae5cdafadceaf622e1c0ff56da04803bf658b3";
+    hash = "sha256-rGru0LqbuJQ4QOts6xYDztAST0K5HCys2gUPZg2w4SE=";
   };
 
   nativeBuildInputs = [
