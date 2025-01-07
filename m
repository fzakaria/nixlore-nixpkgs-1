From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hilbish: 2.3.3 -> 2.3.4
Date: Tue, 07 Jan 2025 00:22:28 +0000
Message-ID: <371614.patch.d6a948fb47fb@nixpkgs.nixlore.dev>
In-Reply-To: <371614@nixpkgs.nixlore.dev>
References: <371614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371614/commits/d6a948fb47fb4d7cbb41e5490d700d3afe33bd7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hilbish/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hilbish/package.nix b/pkgs/by-name/hi/hilbish/package.nix
index 6b2b77b49d24..39a0dadb9d1a 100644
--- a/pkgs/by-name/hi/hilbish/package.nix
+++ b/pkgs/by-name/hi/hilbish/package.nix
@@ -6,19 +6,19 @@
 
 buildGoModule rec {
   pname = "hilbish";
-  version = "2.3.3";
+  version = "2.3.4";
 
   src = fetchFromGitHub {
     owner = "Rosettea";
     repo = "Hilbish";
     tag = "v${version}";
-    hash = "sha256-rDE9zxkCnnvc1OWd4Baei/Bw9KdFRV7DOorxLSD/KhM";
+    hash = "sha256-rEBUrDdJBCywuSmsxFLl4+uSwz06km2nztH5aCGcGiE=";
     fetchSubmodules = true;
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-8t3JBQEAmWcAlgA729IRpiewlgnRd5DQxHLTfwquE3o";
+  vendorHash = "sha256-8t3JBQEAmWcAlgA729IRpiewlgnRd5DQxHLTfwquE3o=";
 
   ldflags = [
     "-s"
