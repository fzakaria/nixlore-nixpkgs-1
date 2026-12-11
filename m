From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] runs-on-cli: 3.7.0 -> 3.8.0
Date: Fri, 11 Dec 2026 15:52:54 +0000
Message-ID: <600860.patch.20db82eedc02@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/20db82eedc025d6ca5fda47d12995a7958224cf2
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runs-on-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runs-on-cli/package.nix b/pkgs/by-name/ru/runs-on-cli/package.nix
index 4827ac3bccc0..2cfda14da589 100644
--- a/pkgs/by-name/ru/runs-on-cli/package.nix
+++ b/pkgs/by-name/ru/runs-on-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "runs-on-cli";
-  version = "3.7.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "runs-on";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yDp191Jm0VVSypQunraPkt+DT6eNZmDk1+1iz2kkguI=";
+    hash = "sha256-K93WLzpniAD/YBd4R/hcPcFfoy1IS3ffrttmdDygZzM=";
   };
 
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     sed -i -E 's/^(go [0-9]+\.[0-9]+)\.[0-9]+$/\1/' go.mod
   '';
 
-  vendorHash = "sha256-8S/peKk4MjBAWz+S24Y/2hXTjQXt2c0hxfG2FOK0iXQ=";
+  vendorHash = "sha256-UzuBmzRHFDDC97VE5NmbKaQMPGzm296rrffmKPOAduk=";
 
   # Test spins up an httptest server, which needs a loopback bind
   __darwinAllowLocalNetworking = true;
