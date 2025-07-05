From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.examples: Add rust.rustcTarget for ppc64-elfv1
Date: Sat, 05 Jul 2025 17:31:29 +0000
Message-ID: <422748.patch.b01e0f3ae5ae@nixpkgs.nixlore.dev>
In-Reply-To: <422748@nixpkgs.nixlore.dev>
References: <422748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422748/commits/b01e0f3ae5ae7a27b5cb812c6203d99cbdeb12fb
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index e7e5d502ad5d..9f67c109c787 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -23,6 +23,7 @@ rec {
 
   ppc64-elfv1 = {
     config = "powerpc64-unknown-linux-gnuabielfv1";
+    rust.rustcTarget = "powerpc64-unknown-linux-gnu";
   };
   ppc64-elfv2 = {
     config = "powerpc64-unknown-linux-gnuabielfv2";
