From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests.tomcat: add anthonyroussel to maintainers
Date: Tue, 05 Dec 2023 18:34:20 +0000
Message-ID: <272317.patch.4ab192e26000@nixpkgs.nixlore.dev>
In-Reply-To: <272317@nixpkgs.nixlore.dev>
References: <272317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272317/commits/4ab192e2600002d8da635e1e7f7c9b4e4262ec2c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3c4d8ae8af158ddc33c0a8131a113dbb2056b96)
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
