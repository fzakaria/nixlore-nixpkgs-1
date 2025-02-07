From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] walk: 1.10.0 -> 1.10.1
Date: Fri, 07 Feb 2025 16:04:01 +0000
Message-ID: <380126.patch.dc81385ef189@nixpkgs.nixlore.dev>
In-Reply-To: <380126@nixpkgs.nixlore.dev>
References: <380126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380126/commits/dc81385ef189ce7d84492184d514db9f903f2c39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/walk/package.nix b/pkgs/by-name/wa/walk/package.nix
index 46d9d91300e9..441985c77f14 100644
--- a/pkgs/by-name/wa/walk/package.nix
+++ b/pkgs/by-name/wa/walk/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "walk";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "antonmedv";
     repo = "walk";
     rev = "v${version}";
-    hash = "sha256-wGiRMNgp5NZVj8ILyQ2C/iqpjv4XgphRfWcF/CSMj48=";
+    hash = "sha256-BglvfbJ0YTqErXt0UPJsX39gAFT5RF3oZV0yrJvcfaY=";
   };
 
   vendorHash = "sha256-MTM7zR5OYHbzAm07FTLvXVnESARg50/BZrB2bl+LtXM=";
