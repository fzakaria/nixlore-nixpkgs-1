From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixosTests.sourcehut: add myself as maintainer
Date: Fri, 01 Dec 2023 00:16:22 +0000
Message-ID: <271324.patch.262cb39d4fc5@nixpkgs.nixlore.dev>
In-Reply-To: <271324@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324/commits/262cb39d4fc51471d4eeff339c9d107417fc09f8
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sourcehut/sourcehut.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/sourcehut/sourcehut.nix b/nixos/tests/sourcehut/sourcehut.nix
index 0bf2b7bdac7e..9cce4a0d335d 100644
--- a/nixos/tests/sourcehut/sourcehut.nix
+++ b/nixos/tests/sourcehut/sourcehut.nix
@@ -14,7 +14,7 @@ in
 {
   name = "sourcehut";
 
-  meta.maintainers = [ pkgs.lib.maintainers.tomberek ];
+  meta.maintainers = with pkgs.lib.maintainers; [ tomberek nessdoor ];
 
   nodes.machine = { config, pkgs, nodes, ... }: {
     # buildsrht needs space
