From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fix: drop useless comment
Date: Mon, 03 Mar 2025 23:54:01 +0000
Message-ID: <386878.patch.e0bd4656e160@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/e0bd4656e1604ee4e05521c52c562f188293e075
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index 377d929fed0d..47dd4ec31b99 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -39,9 +39,6 @@ buildGoModule rec {
     mv $out/bin/openbao $out/bin/bao
   '';
 
-  # TODO: Enable the NixOS tests after adding OpenBao as a NixOS service in an upcoming PR and
-  # adding NixOS tests
-  #
   passthru.tests = { inherit (nixosTests) openbao openbao-postgresql openbao-dev; };
 
   passthru.tests.version = testers.testVersion {
