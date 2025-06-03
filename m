From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.anubis: add ryand56 as maintainer
Date: Tue, 03 Jun 2025 07:42:37 +0000
Message-ID: <413513.patch.1f7bc4955242@nixpkgs.nixlore.dev>
In-Reply-To: <413513@nixpkgs.nixlore.dev>
References: <413513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413513/commits/1f7bc4955242e6b8e1cfc1fef81b80fdff44bbf4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
