From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.cross.sanity: add pkgs.pkgsCross.musl64.crosvm
Date: Fri, 17 Nov 2023 08:39:06 +0000
Message-ID: <268061.patch.b6b0d4aa3357@nixpkgs.nixlore.dev>
In-Reply-To: <268061@nixpkgs.nixlore.dev>
References: <268061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268061/commits/b6b0d4aa3357653800b3873daafba6465924a2b7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should pass as soon as

  https://github.com/NixOS/nixpkgs/pull/267876

is merged.
---
 pkgs/test/cross/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index 71d7d5f75ef0..7859acc8d050 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -153,6 +153,8 @@ let
     # x86_64-linux buildPlatform.
     pkgs.pkgsMusl.pkgsCross.gnu64.hello
 
+    pkgs.pkgsCross.musl64.crosvm
+
     # Two web browsers -- exercises almost the entire packageset
     pkgs.pkgsCross.aarch64-multiplatform.qt5.qutebrowser
     pkgs.pkgsCross.aarch64-multiplatform.firefox
