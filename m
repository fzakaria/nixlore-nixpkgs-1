From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.20 -> 8.1.23
Date: Sat, 12 Dec 2026 07:07:31 +0000
Message-ID: <601183.patch.9cc7276ff543@nixpkgs.nixlore.dev>
In-Reply-To: <601183@nixpkgs.nixlore.dev>
References: <601183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601183/commits/9cc7276ff54343037e922c2e4a6e34da8b5eb655
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.1.21
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.1.22
https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.1.23

vendorHash is unchanged: go.mod and go.sum are identical between the two
tags.

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit e9f708f6bb2ac3ae055ae2f36d03da9163ec659b)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 01431d5c2593..95efefb111f6 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.20";
+  version = "8.1.23";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NkvZzUjD8KxiBgcsiIq5/D2JXfYFSUJ4BwQlQ28XAF4=";
+    hash = "sha256-MqB8aR2GRjB3o5FFb/g2XFBRc5JAFgFn5vSGrp9LMHY=";
   };
 
   vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
