From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mod: 0.7.1 -> 0.8.0
Date: Wed, 19 Mar 2025 00:10:44 +0000
Message-ID: <391123.patch.b1541dc9e4d6@nixpkgs.nixlore.dev>
In-Reply-To: <391123@nixpkgs.nixlore.dev>
References: <391123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391123/commits/b1541dc9e4d63a343caba9fb5004f9528c4611cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mod/package.nix b/pkgs/by-name/mo/mod/package.nix
index 2a866dbd54d5..3e631c81e2b9 100644
--- a/pkgs/by-name/mo/mod/package.nix
+++ b/pkgs/by-name/mo/mod/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "mod";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "marwan-at-work";
     repo = "mod";
     rev = "v${version}";
-    sha256 = "sha256-QkLARUN/NiN0D6VEhosdFJSce6DP+sWRWFwAEocZaOQ=";
+    sha256 = "sha256-P0FE0Sl4IXH6DAETnlBwQ2CR0X0AP9Z0noW99By7mxU=";
   };
 
-  vendorHash = "sha256-5A4W99wcuXMWH0s+uykBWuKCxo8wr3GbTpUKj+Ql0os=";
+  vendorHash = "sha256-GiE2RNAxbKpIekn54bfYlNvIcQo8D3ysmPSvxQhujYI=";
 
   doCheck = false;
 
