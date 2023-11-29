From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests.tomcat: add anthonyroussel to maintainers
Date: Wed, 29 Nov 2023 07:34:59 +0000
Message-ID: <270847.patch.b3c4d8ae8af1@nixpkgs.nixlore.dev>
In-Reply-To: <270847@nixpkgs.nixlore.dev>
References: <270847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270847/commits/b3c4d8ae8af158ddc33c0a8131a113dbb2056b96
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tomcat.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/tomcat.nix b/nixos/tests/tomcat.nix
index a5f219e104ad..ff58ca8ac618 100644
--- a/nixos/tests/tomcat.nix
+++ b/nixos/tests/tomcat.nix
@@ -1,5 +1,6 @@
 import ./make-test-python.nix ({ pkgs, ... }: {
   name = "tomcat";
+  meta.maintainers = [ lib.maintainers.anthonyroussel ];
 
   nodes.machine = { pkgs, ... }: {
     services.tomcat = {
