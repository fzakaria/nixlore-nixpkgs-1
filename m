From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucode: 0.0.20231102 -> 0.0.20250529
Date: Mon, 02 Jun 2025 17:19:55 +0000
Message-ID: <413301.patch.217d1107aa8f@nixpkgs.nixlore.dev>
In-Reply-To: <413301@nixpkgs.nixlore.dev>
References: <413301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413301/commits/217d1107aa8f23dc314e3621b9eb06322a4082fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/ucode/package.nix b/pkgs/by-name/uc/ucode/package.nix
index 8395bff407fc..d3e1c4e603a2 100644
--- a/pkgs/by-name/uc/ucode/package.nix
+++ b/pkgs/by-name/uc/ucode/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ucode";
-  version = "0.0.20231102";
+  version = "0.0.20250529";
 
   src = fetchFromGitHub {
     owner = "jow-";
     repo = "ucode";
     rev = "v${version}";
-    hash = "sha256-dJjlwuQLS73D6W/bmhWLPPaT7himQyO1RvD+MXVxBMw=";
+    hash = "sha256-V8WGd4rSuCtGIA5oTfnagp0Dmh5FNG87/MJSeILtbM4=";
   };
 
   buildInputs = [
