From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goflow: 3.4.5 -> 3.5.0
Date: Wed, 22 Jan 2025 01:16:53 +0000
Message-ID: <375701.patch.6f9e39c52814@nixpkgs.nixlore.dev>
In-Reply-To: <375701@nixpkgs.nixlore.dev>
References: <375701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375701/commits/6f9e39c528143151c3e08b6ce01260cfde31d1fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goflow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goflow/package.nix b/pkgs/by-name/go/goflow/package.nix
index 04937583cc30..fa1ffe01aeb2 100644
--- a/pkgs/by-name/go/goflow/package.nix
+++ b/pkgs/by-name/go/goflow/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "goflow";
-  version = "3.4.5";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-2tQADlAajuiNtygdu2SCu2EF3NAuloQL0ROBMUZudZU=";
+    sha256 = "sha256-dNu/z48wzUExGsfpKSWmLwhtqbs/Xi+4PFKRjTxt9DI=";
   };
 
-  vendorHash = "sha256-fOlfVI8v7KqNSRhAPlZBSHKfZRlCbCgjnMV/6bsqDhg=";
+  vendorHash = "sha256-8Vz6zNxFAFjg6VGYaoYbFEp+fJXu3jrC7HJFxdQRkjw=";
 
   meta = with lib; {
     description = "NetFlow/IPFIX/sFlow collector in Go";
