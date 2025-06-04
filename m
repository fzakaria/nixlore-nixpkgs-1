From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] maintainers/nixos-tests-for-files.nix: Use ./
Date: Wed, 04 Jun 2025 12:55:46 +0000
Message-ID: <413892.patch.97d237be1373@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/97d237be13737df01a4ebda56eba3ebb628dacb4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it clear that it's a path value literal.
We generally prefix ./ even if it's not strictly necessary, because it helps the reader.

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 maintainers/nixos-tests-for-files.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix
index da585853b68b..4d46733b3a22 100644
--- a/maintainers/nixos-tests-for-files.nix
+++ b/maintainers/nixos-tests-for-files.nix
@@ -4,7 +4,7 @@
   A more detailed structure than a list is available in the `meta.tests` option value.
 
   Example:
-    nix-build maintainers/nixos-tests-for-files.nix --arg files '[ nixos/modules/services/databases/postgresql.nix ]'
+    nix-build maintainers/nixos-tests-for-files.nix --arg files '[ ./nixos/modules/services/databases/postgresql.nix ]'
 */
 {
   files,
