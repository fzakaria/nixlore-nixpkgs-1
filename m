From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mihomo-party: 1.4.5 -> 1.4.7
Date: Sat, 12 Oct 2024 16:16:54 +0000
Message-ID: <348111.patch.587819797824@nixpkgs.nixlore.dev>
In-Reply-To: <348111@nixpkgs.nixlore.dev>
References: <348111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348111/commits/5878197978244207afce13d8ff304464782f7d78
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 2a0d608d535e..d7096fded672 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.4.5";
+  version = "1.4.7";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-O332nt2kgpDGY84S78Tx2PGUw1Pyj80ab2ZE3woYm4Y=";
-        aarch64-linux = "sha256-RUKM1IcOazfLjzKJrfX5COcrrV+bI6bLTDJkE01KeSw=";
+        x86_64-linux = "sha256-aZrNtf5o7HXT8T9MEhcU7X2LWCRvTUZiCIgfJjfbKQs=";
+        aarch64-linux = "sha256-mCbSqhuAHy089QTA3lq0p+elvdYffouZD4Cv4FSxuC4=";
       };
     in
     fetchurl {
