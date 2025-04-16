From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad-pack: 0.2.0 -> 0.3.0
Date: Wed, 16 Apr 2025 08:02:54 +0000
Message-ID: <399108.patch.8d3561e9e620@nixpkgs.nixlore.dev>
In-Reply-To: <399108@nixpkgs.nixlore.dev>
References: <399108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399108/commits/8d3561e9e6207a0143425aced505ac4889daa3e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomad-pack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nomad-pack/package.nix b/pkgs/by-name/no/nomad-pack/package.nix
index 0e5e0c6154dc..b2747e93fc6c 100644
--- a/pkgs/by-name/no/nomad-pack/package.nix
+++ b/pkgs/by-name/no/nomad-pack/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "nomad-pack";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "nomad-pack";
     rev = "v${version}";
-    sha256 = "sha256-dw6sueC1qibJYc6sbZX8HJlEf9R6O8dlE1aobw70UHw=";
+    sha256 = "sha256-QtpTnChLB9OfzLSJXr19geHzxmOeL5DQ0G4fgcqCdbc=";
   };
 
-  vendorHash = "sha256-BKYJ9FZXKpFwK3+mrZAXRkfitSY9jeOLLeC0BOsKc/A=";
+  vendorHash = "sha256-lygNUHerj9bMJk2+PTUeAJIdTPK9nUYXaByZpzh7uLY=";
 
   # skip running go tests as they require network access
   doCheck = false;
