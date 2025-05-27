From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeekstd: 0.2.3 -> 0.3.0
Date: Tue, 27 May 2025 18:10:32 +0000
Message-ID: <411481.patch.3a05cdb018fd@nixpkgs.nixlore.dev>
In-Reply-To: <411481@nixpkgs.nixlore.dev>
References: <411481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411481/commits/3a05cdb018fddb6104a386ef497ecc24800d8a07
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rorosen/zeekstd/releases/tag/v0.3.0-cli
---
 pkgs/by-name/ze/zeekstd/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
index 424954b4823c..a8268c29120e 100644
--- a/pkgs/by-name/ze/zeekstd/package.nix
+++ b/pkgs/by-name/ze/zeekstd/package.nix
@@ -5,22 +5,22 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeekstd";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "rorosen";
     repo = "zeekstd";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-URQ8UiCy8qnm0VM55BqPgIthR4AIyRk+fgowAFxvXwM=";
+    tag = "v${finalAttrs.version}-cli";
+    hash = "sha256-9sUo3RptvCtxmtV49+X09TrOH2t+zB/PCYmeYLWNeGU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-lS4RQuwvY6bRpsev7RI3XWBPbrdek5im/rkzP+Cmgpc=";
+  cargoHash = "sha256-ggEXjfv4PxVfD7poeFXeACMIMh0A7ar2sm2epY5TO1Y=";
 
   meta = {
     description = "CLI tool that works with the zstd seekable format";
     homepage = "https://github.com/rorosen/zeekstd";
-    changelog = "https://github.com/rorosen/zeekstd/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/rorosen/zeekstd/releases/tag/v${finalAttrs.version}-cli";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.rorosen ];
     mainProgram = "zeekstd";
