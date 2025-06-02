From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcfldd: 1.9.2 -> 1.9.3
Date: Mon, 02 Jun 2025 00:51:12 +0000
Message-ID: <413091.patch.2c88839bef09@nixpkgs.nixlore.dev>
In-Reply-To: <413091@nixpkgs.nixlore.dev>
References: <413091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413091/commits/2c88839bef099c4238d2de2ca532ca22005019ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcfldd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcfldd/package.nix b/pkgs/by-name/dc/dcfldd/package.nix
index 49b1c2a28088..9ae7a02ba035 100644
--- a/pkgs/by-name/dc/dcfldd/package.nix
+++ b/pkgs/by-name/dc/dcfldd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dcfldd";
-  version = "1.9.2";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     owner = "resurrecting-open-source-projects";
     repo = "dcfldd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IRyc57UBsUgW8WALRhYSvT1rKIt27PBiT7MWCPJL0mY=";
+    hash = "sha256-xn1+8hLiLQMOv0q0Jkuqha9EZSJWMbCksnq/G6n4vQ8=";
   };
 
   strictDeps = true;
