From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paretosecurity: 0.2.27 -> 0.2.31
Date: Tue, 03 Jun 2025 22:07:32 +0000
Message-ID: <413736.patch.2ba63d3558ca@nixpkgs.nixlore.dev>
In-Reply-To: <413736@nixpkgs.nixlore.dev>
References: <413736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413736/commits/2ba63d3558ca8c30456bcd4a9c6aa6f6c6ebc495
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 190febec5b90a5fae1da7ac705feffb51f58d3aa)
---
 pkgs/by-name/pa/paretosecurity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
index 05211c8098fe..53722be17a66 100644
--- a/pkgs/by-name/pa/paretosecurity/package.nix
+++ b/pkgs/by-name/pa/paretosecurity/package.nix
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     webkitgtk_4_1
   ];
   pname = "paretosecurity";
-  version = "0.2.27";
+  version = "0.2.31";
 
   src = fetchFromGitHub {
     owner = "ParetoSecurity";
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-dYQNSzovWCX7sj7VjgBc5GHz+5dKLTiB5pvbVSLMyqY=";
   };
 
-  vendorHash = "sha256-PhuHRs0PjIJqY3ZBC4ga7zFxgf57xfPjJ3VIDaA61F0";
+  vendorHash = "sha256-PhuHRs0PjIJqY3ZBC4ga7zFxgf57xfPjJ3VIDaA61F0=";
   proxyVendor = true;
 
   # Skip building the Windows installer
