From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duplicacy: 3.2.3 -> 3.2.4
Date: Wed, 06 Nov 2024 02:55:55 +0000
Message-ID: <353949.patch.aa726faeb227@nixpkgs.nixlore.dev>
In-Reply-To: <353949@nixpkgs.nixlore.dev>
References: <353949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353949/commits/aa726faeb227caef65467f725ebd3e56f6217f8f
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicacy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duplicacy/package.nix b/pkgs/by-name/du/duplicacy/package.nix
index 3d818f8d9006..a8503ac84b6f 100644
--- a/pkgs/by-name/du/duplicacy/package.nix
+++ b/pkgs/by-name/du/duplicacy/package.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "duplicacy";
-  version = "3.2.3";
+  version = "3.2.4";
 
   src = fetchFromGitHub {
     owner = "gilbertchen";
     repo = "duplicacy";
     rev = "v${version}";
-    hash = "sha256-7LflTRBB4JG84QM46wvSJrP4o3CHV4gnR24RJgDSlDg=";
+    hash = "sha256-JxBS40g97GPTzKXW+k0RrwLBuK4ItLvnVHzBZRSOEIM=";
   };
 
   vendorHash = "sha256-4M/V4vP9XwHBkZ6UwsAxZ81YAzP4inuNC5yI+5ygQsA=";
