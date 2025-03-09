From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.r8125: 9.014.01 -> 9.015.00
Date: Sun, 09 Mar 2025 16:28:33 +0000
Message-ID: <388465.patch.b8f3ccd185c2@nixpkgs.nixlore.dev>
In-Reply-To: <388465@nixpkgs.nixlore.dev>
References: <388465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388465/commits/b8f3ccd185c2e9018086e59f86e2a4558411ea8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8125/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
index 3b2bdb45e812..e7e04a165d6d 100644
--- a/pkgs/os-specific/linux/r8125/default.nix
+++ b/pkgs/os-specific/linux/r8125/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   pname = "r8125";
   # On update please verify (using `diff -r`) that the source matches the
   # realtek version.
-  version = "9.014.01";
+  version = "9.015.00";
 
   # This is a mirror. The original website[1] doesn't allow non-interactive
   # downloads, instead emailing you a download link.
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "louistakepillz";
     repo = "r8125";
     rev = version;
-    sha256 = "sha256-vYgAOmKFQZDKrZsS3ynXB0DrT3wU0JWzNTYO6FyMG9M=";
+    sha256 = "sha256-ceJXSOyAFis2RVhjVhtoGai4/22Si4j1OG083A2jlt0=";
   };
 
   hardeningDisable = [ "pic" ];
