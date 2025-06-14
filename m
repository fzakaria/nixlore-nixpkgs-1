From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] missed change
Date: Sat, 14 Jun 2025 02:01:11 +0000
Message-ID: <416571.patch.82c3b14caf14@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/82c3b14caf14108c0086c75221214d267dfeed48
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxy-ns/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index d8db9142879b..80d2c2e1ae4e 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -23,9 +23,11 @@ let
       "-buildvcs=false"
       #"-trimpath" added by default by buildGoModule
     ];
-    postInstall = ''
-      mkdir -p $out/etc/proxy-ns
-    '';
+    /*
+      postInstall = ''
+        mkdir -p $out/etc/proxy-ns
+      '';
+    */
     meta = {
       description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
       mainProgram = "proxy-ns";
