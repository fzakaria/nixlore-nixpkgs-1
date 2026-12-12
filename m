From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.106.4 -> 1.106.5
Date: Sat, 12 Dec 2026 13:24:59 +0000
Message-ID: <601347.patch.6a08d4f3824f@nixpkgs.nixlore.dev>
In-Reply-To: <601347@nixpkgs.nixlore.dev>
References: <601347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601347/commits/6a08d4f3824f8dfc7cf40b7e2f445f0d8fb9beff
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.106.4...v1.106.5
Changelog: https://tailscale.com/changelog#client

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 25359ad8aaa4..32eed9dfbb3a 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -28,7 +28,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tailscale";
-  version = "1.106.4";
+  version = "1.106.5";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ buildGo127Module (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mgi9NeM+U/Abkz1HCHg0vTrEOS4FJpASmJBGIvIVnPE=";
+    hash = "sha256-A8aF0VnBCGVS4tUPtZhesNIFZhhA/Yy6vyNmVWJBV3I=";
   };
 
   vendorHash = "sha256-NCb6McDN52eo4QAeLyMTg7U7pNPeX91yy85LGv9sNJA=";
