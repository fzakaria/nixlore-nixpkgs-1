From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/incus: fix zfs test configuration
Date: Sat, 01 Mar 2025 10:56:22 +0000
Message-ID: <386060.patch.f4fd5a51b507@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060/commits/f4fd5a51b5077370848be10639887181b6aeaec8
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/incus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
index 99a410f8ae5b..1144dd5bd268 100644
--- a/nixos/tests/incus/default.nix
+++ b/nixos/tests/incus/default.nix
@@ -44,6 +44,6 @@ in
 
   zfs = incusTest {
     inherit lts pkgs system;
-    storageLvm = true;
+    storageZfs = true;
   };
 }
