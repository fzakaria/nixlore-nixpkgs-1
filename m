From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-twirp_php: 0.13.0 -> 0.14.0
Date: Fri, 02 May 2025 15:42:12 +0000
Message-ID: <403658.patch.f708d94952b3@nixpkgs.nixlore.dev>
In-Reply-To: <403658@nixpkgs.nixlore.dev>
References: <403658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403658/commits/f708d94952b3be34e5760bcd76d537321f359301
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-twirp_php/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix b/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
index db77baa2df36..59fd7adb3550 100644
--- a/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-twirp_php/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "protoc-gen-twirp_php";
-  version = "0.13.0";
+  version = "0.14.0";
 
   # fetchFromGitHub currently not possible, because go.mod and go.sum are export-ignored
   src = fetchgit {
     url = "https://github.com/twirphp/twirp.git";
     rev = "v${version}";
-    hash = "sha256-Yn1oR69cHu/Q2HDRGzDNZ7RrTkNcwu4eFIrJFbmdhG0=";
+    hash = "sha256-yAq/bgzLJlkdWKdSpsi0QGDNFFvsM8lyjDxU0YvRcaI=";
   };
 
-  vendorHash = "sha256-OjOHHXGWFX1K7berkc8vPXegdlr1QFFMPhRd0D5bK00=";
+  vendorHash = "sha256-4/cIu6J0eQd61FWGyRQ5tMM3G9ev7TNIccrZi93ZlJg=";
 
   subPackages = [ "protoc-gen-twirp_php" ];
 
