From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: 4.39.4 -> 4.39.6
Date: Sun, 13 Jul 2025 08:12:45 +0000
Message-ID: <424767.patch.6f23310a481a@nixpkgs.nixlore.dev>
In-Reply-To: <424767@nixpkgs.nixlore.dev>
References: <424767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424767/commits/6f23310a481aa9b60299992ef9c6a82b43884552
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/authelia/sources.nix b/pkgs/servers/authelia/sources.nix
index a12804d8abfc..5a0fdb706899 100644
--- a/pkgs/servers/authelia/sources.nix
+++ b/pkgs/servers/authelia/sources.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub }:
 rec {
   pname = "authelia";
-  version = "4.39.4";
+  version = "4.39.6";
 
   src = fetchFromGitHub {
     owner = "authelia";
     repo = "authelia";
     rev = "v${version}";
-    hash = "sha256-OIf7Q84uWk2q+lTBQNHHO11QEl7FBGv2uNx+g2GNHE0=";
+    hash = "sha256-u4GXpSBiokzlGxdIsHCqRlqHKSbluErbkWpJ0/ieWRs=";
   };
-  vendorHash = "sha256-Vndkts5e3NSdtTk3rVZSjfuGuafQ3eswoSLLFspXTIw=";
-  pnpmDepsHash = "sha256-hA9STLJbFw5pFHx2Wi3X6JFsTvHzCMFVS3HEJApQ9zM=";
+  vendorHash = "sha256-eTkRc9I/bQkQ5rn54jKS/T0yBs5feAK4MEMzReG/68U=";
+  pnpmDepsHash = "sha256-Dvcwzdv72Rx9qS5nmBjxDOlCHWPg9Abas24ecxoTZUc=";
 }
