From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.anubis: add ryand56 as maintainer
Date: Wed, 11 Jun 2025 09:39:01 +0000
Message-ID: <415802.patch.28b53c659dca@nixpkgs.nixlore.dev>
In-Reply-To: <415802@nixpkgs.nixlore.dev>
References: <415802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415802/commits/28b53c659dca56c4abcf0e47584e6da993c0c67b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f7bc4955242e6b8e1cfc1fef81b80fdff44bbf4)
---
 nixos/tests/anubis.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/anubis.nix b/nixos/tests/anubis.nix
index 630fe6203d61..05771339f4aa 100644
--- a/nixos/tests/anubis.nix
+++ b/nixos/tests/anubis.nix
@@ -4,6 +4,7 @@
   meta.maintainers = with lib.maintainers; [
     soopyc
     nullcube
+    ryand56
   ];
 
   nodes.machine =
