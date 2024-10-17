From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.76.0 -> 1.76.1
Date: Thu, 17 Oct 2024 04:32:40 +0000
Message-ID: <349200.patch.c9ee9d80d6fa@nixpkgs.nixlore.dev>
In-Reply-To: <349200@nixpkgs.nixlore.dev>
References: <349200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349200/commits/c9ee9d80d6fa20b34d23a2954eaa64f7dfec6077
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.76.0...v1.76.1
Changelog: https://github.com/tailscale/tailscale/releases/tag/v1.76.1
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/servers/tailscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index c01b02914221..466e4b93c63a 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -15,7 +15,7 @@
 }:
 
 let
-  version = "1.76.0";
+  version = "1.76.1";
 in
 buildGoModule {
   pname = "tailscale";
@@ -27,7 +27,7 @@ buildGoModule {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-fCUrZ+rrNJ9+XYjCtgaTUWmWczBbavtPe1pFM3L913w=";
+    hash = "sha256-tuD7GlBZdXPORZkBISp9QDj592a1OX3T+EVysuG+xWw=";
   };
 
   patches = [
