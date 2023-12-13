From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vault-bin: 1.13.7 -> 1.13.12
Date: Wed, 13 Dec 2023 21:13:25 +0000
Message-ID: <274071.patch.c27f6069ff83@nixpkgs.nixlore.dev>
In-Reply-To: <274071@nixpkgs.nixlore.dev>
References: <274071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274071/commits/c27f6069ff83d7720cafb1f807ab8db9aff10783
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-6337, CVE-2023-5954, CVE-2023-5954 and CVE-2023-3775.

https://github.com/hashicorp/vault/releases/tag/v1.13.12
https://github.com/hashicorp/vault/releases/tag/v1.13.11
https://github.com/hashicorp/vault/releases/tag/v1.13.10
https://github.com/hashicorp/vault/releases/tag/v1.13.9
https://github.com/hashicorp/vault/releases/tag/v1.13.8
---
 pkgs/tools/security/vault/vault-bin.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
index c10f44469888..54387682ea26 100644
--- a/pkgs/tools/security/vault/vault-bin.nix
+++ b/pkgs/tools/security/vault/vault-bin.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vault-bin";
-  version = "1.13.7";
+  version = "1.13.12";
 
   src =
     let
@@ -16,11 +16,11 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       sha256 = selectSystem {
-        x86_64-linux = "sha256-SdTcfUPTQYDJKe9V+ycKl0X/r3V2MgOev6zk6e4qDjw=";
-        aarch64-linux = "sha256-+f6shcorp1wEbUVqq3WHQRZN+GUAmWocmvjq3btFo30=";
-        i686-linux = "sha256-eJim5d+p3vXs0dUCABh6CVlrno+E2+j0RqPk4ozQm/g=";
-        x86_64-darwin = "sha256-QvdN7l2/ZCGtLAhoXNBcE6uCrXsx/7CAcIuvvyBaM0Q=";
-        aarch64-darwin = "sha256-s2A9EE5GO2aV/FRdDObRgBdwY+0YhacFxzPZs4FMwA8=";
+        x86_64-linux = "sha256-lylEKenCnYKwyCxSExyr0PkxdOeSmrO05dVkWOI9uFI=";
+        aarch64-linux = "sha256-RTgRR0lN8cb59qNIzNSWkl+ptw22WyHoS5XgjdytILA=";
+        i686-linux = "sha256-cvnh7JJ7tVm48AZXSqojrhCosDDcq0d0eAP8rRktunE=";
+        x86_64-darwin = "sha256-4Q9MuffL6PSBWAliIvPIn8XG1zUTm07WvEiRs1uXPZU=";
+        aarch64-darwin = "sha256-6TLESi/Hu6gI/wroihneRLBoXYEF6c6VdUgMDS2R+R8=";
       };
     in
     fetchzip {
