From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.76.1 -> 1.76.3
Date: Thu, 31 Oct 2024 15:33:43 +0000
Message-ID: <352642.patch.2e3fd6383a37@nixpkgs.nixlore.dev>
In-Reply-To: <352642@nixpkgs.nixlore.dev>
References: <352642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352642/commits/2e3fd6383a37914261922b0dd604e8bcc6d462f9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.76.1...v1.76.3

Changelog: https://github.com/tailscale/tailscale/releases/tag/v1.76.3
(cherry picked from commit 1bff3a48c96599666ee3a3da41c3c81e017a4476)
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index cdf5a17c8009..9dab6e8c8531 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "1.76.1";
+  version = "1.76.3";
 in
 buildGo123Module {
   pname = "tailscale";
@@ -24,7 +24,7 @@ buildGo123Module {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-tuD7GlBZdXPORZkBISp9QDj592a1OX3T+EVysuG+xWw=";
+    hash = "sha256-bSMtBIIpLVbADjHBojeO7VM/Ny+aWM1bz29ZuhOvjRY=";
   };
 
   patches = [
