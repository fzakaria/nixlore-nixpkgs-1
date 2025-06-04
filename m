From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] maintainers/nixos-tests-for-files: Use acme in example
Date: Wed, 04 Jun 2025 12:55:51 +0000
Message-ID: <413892.patch.95890e4bb420@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/95890e4bb42072ae1ac33df6089a133e9b129a8b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not super quick, but faster than the postgresql case.
---
 maintainers/scripts/nixos-tests-for-files.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/nixos-tests-for-files.nix b/maintainers/scripts/nixos-tests-for-files.nix
index f8e7fa3b0978..b565cb75d400 100644
--- a/maintainers/scripts/nixos-tests-for-files.nix
+++ b/maintainers/scripts/nixos-tests-for-files.nix
@@ -6,7 +6,7 @@
   A more detailed structure than a list is available in the `meta.tests` option value.
 
   Example usage (to be run from the Nixpkgs root):
-    nix-build maintainers/scripts/nixos-tests-for-files.nix --arg files '[ ./nixos/modules/services/databases/postgresql.nix ]'
+    nix-build maintainers/scripts/nixos-tests-for-files.nix --arg files '[ ./nixos/modules/security/acme ]'
 */
 {
   files,
