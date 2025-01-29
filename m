From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2024.263.131851 -> 2025.29.139384
Date: Wed, 29 Jan 2025 11:12:06 +0000
Message-ID: <377730.patch.cdad6b8d09ad@nixpkgs.nixlore.dev>
In-Reply-To: <377730@nixpkgs.nixlore.dev>
References: <377730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377730/commits/cdad6b8d09ad882ca0be64ef87f8d86763096767
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/twingate.nix | 2 +-
 pkgs/by-name/tw/twingate/package.nix           | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
index 4e9edf6bb23d..87d9ebb37104 100644
--- a/nixos/modules/services/networking/twingate.nix
+++ b/nixos/modules/services/networking/twingate.nix
@@ -26,4 +26,4 @@ in
 
     environment.systemPackages = [ cfg.package ]; # For the CLI.
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 6525bdf0f0e4..6c31ba918e34 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2024.263.131851";
+  version = "2025.29.139348";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-8rmTGCHROdq+g+IsuZUMbhXfQEKfiy0riSXjLZ2yDhA=";
+    hash = "sha256-xFL6IG232i2MYKgWwMsHssqtE5yne4pArBWVMGzfD9M=";
   };
 
   buildInputs = [
