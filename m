From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] singularity-tools: rearrarnge the input parameters
Date: Sat, 18 Nov 2023 00:09:06 +0000
Message-ID: <268199.patch.6a9b288a0f02@nixpkgs.nixlore.dev>
In-Reply-To: <268199@nixpkgs.nixlore.dev>
References: <268199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268199/commits/6a9b288a0f02e7d0dd7f5906ee8d1faa0e788929
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index cd10a9960421..3c39dd3851eb 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -1,16 +1,16 @@
-{ runCommand
-, lib
+{ lib
 , stdenv
-, storeDir ? builtins.storeDir
-, writeScript
-, singularity
-, writeClosure
-, bash
+, runCommand
 , vmTools
+, writeClosure
+, writeScript
+, e2fsprogs
 , gawk
 , util-linux
+, bash
 , runtimeShell
-, e2fsprogs
+, singularity
+, storeDir ? builtins.storeDir
 }:
 rec {
   shellScript = name: text:
