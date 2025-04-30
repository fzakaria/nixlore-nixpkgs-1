From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honeyvent: 1.1.0 -> 1.1.3
Date: Wed, 30 Apr 2025 07:28:32 +0000
Message-ID: <402988.patch.f026e745297a@nixpkgs.nixlore.dev>
In-Reply-To: <402988@nixpkgs.nixlore.dev>
References: <402988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402988/commits/f026e745297aadf8c77978e6cd2ec92ef2249217
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honeyvent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/honeyvent/package.nix b/pkgs/by-name/ho/honeyvent/package.nix
index 9b018da8a14f..565b91987fea 100644
--- a/pkgs/by-name/ho/honeyvent/package.nix
+++ b/pkgs/by-name/ho/honeyvent/package.nix
@@ -5,14 +5,14 @@
 }:
 buildGoModule rec {
   pname = "honeyvent";
-  version = "1.1.0";
+  version = "1.1.3";
   vendorHash = null;
 
   src = fetchFromGitHub {
     owner = "honeycombio";
     repo = "honeyvent";
     rev = "v${version}";
-    hash = "sha256-yFQEOshjaH6fRCQ7IZChANI9guZlTXk35p1NzQvxUdI=";
+    hash = "sha256-L8hM4JJDDfVv/0O8H3lcI0SRVjDMYC82HG/4WU6Vim8=";
   };
 
   meta = with lib; {
