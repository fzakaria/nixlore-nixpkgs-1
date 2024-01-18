From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs.test.sanity: add pkgsCross.alpha-unknown-linux-gnu.stdenv
Date: Thu, 18 Jan 2024 08:32:16 +0000
Message-ID: <281726.patch.7ffa2ac7fab2@nixpkgs.nixlore.dev>
In-Reply-To: <281726@nixpkgs.nixlore.dev>
References: <281726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281726/commits/7ffa2ac7fab2bbe3eb2118cabee91c5f3feda8c5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test case to confirm that the fix in

  https://github.com/NixOS/nixpkgs/pull/275631

remains fixed.
---
 pkgs/test/cross/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index b4da2de5c5b8..a9c4d09b6675 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -135,6 +135,7 @@ let
     pkgs.pkgsLLVM.stdenv
     pkgs.pkgsStatic.bash
     #pkgs.pkgsCross.gnu64_simplekernel.bash   # https://github.com/NixOS/nixpkgs/issues/264989
+    pkgs.pkgsCross.alpha-unknown-linux-gnu.stdenv
     pkgs.pkgsCross.arm-embedded.stdenv
     pkgs.pkgsCross.sheevaplug.stdenv  # for armv5tel
     pkgs.pkgsCross.raspberryPi.stdenv  # for armv6l
