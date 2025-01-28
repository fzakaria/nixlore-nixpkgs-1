From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pebble: 2.10.1 -> 2.10.3
Date: Tue, 28 Jan 2025 09:46:06 +0000
Message-ID: <377514.patch.9d3bc6f55072@nixpkgs.nixlore.dev>
In-Reply-To: <377514@nixpkgs.nixlore.dev>
References: <377514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377514/commits/9d3bc6f5507215a61824074f69c22281079cf8e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pebble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/pebble/package.nix b/pkgs/by-name/pe/pebble/package.nix
index 82ca38e865cc..8abe187968d5 100644
--- a/pkgs/by-name/pe/pebble/package.nix
+++ b/pkgs/by-name/pe/pebble/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pebble";
-  version = "2.10.1";
+  version = "2.10.3";
 
   src = fetchFromGitHub {
     owner = "letsencrypt";
     repo = "pebble";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-O9lVC/GhbN3R7RuWZzr1kznbz0ffr+qdNSa/FpVTWzY=";
+    hash = "sha256-h2ZHs17GemiDhcsMavCfUds4YHPSF/UObHC31Bw8T4o=";
   };
 
   vendorHash = null;
