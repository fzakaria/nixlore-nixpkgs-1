From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/rust/humility/default.nix
Date: Fri, 28 Mar 2025 20:53:36 +0000
Message-ID: <394104.patch.85103c82dd5c@nixpkgs.nixlore.dev>
In-Reply-To: <394104@nixpkgs.nixlore.dev>
References: <394104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394104/commits/85103c82dd5ceeea8cd523ec985c793f7b208f7f
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/humility/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/humility/default.nix b/pkgs/development/tools/rust/humility/default.nix
index 666234fbe129..9e3520509071 100644
--- a/pkgs/development/tools/rust/humility/default.nix
+++ b/pkgs/development/tools/rust/humility/default.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "humility";
-  version = "unstable-2025-02-25";
+  version = "0-unstable-2025-02-25";
 
   nativeBuildInputs = [
     pkg-config
