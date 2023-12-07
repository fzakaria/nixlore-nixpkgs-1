From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add myself as maintainer for the restic tests
Date: Thu, 07 Dec 2023 05:48:15 +0000
Message-ID: <272610.patch.8610e082e04a@nixpkgs.nixlore.dev>
In-Reply-To: <272610@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610/commits/8610e082e04a6dde08af882fbaac74723ae75d5e
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/restic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 4111720cf6be..4b126a3d76d1 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -43,7 +43,7 @@ import ./make-test-python.nix (
     name = "restic";
 
     meta = with pkgs.lib.maintainers; {
-      maintainers = [ bbigras i077 ];
+      maintainers = [ bbigras i077 ibizaman ];
     };
 
     nodes = {
