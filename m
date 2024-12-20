From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimble: 0.16.3 -> 0.16.4
Date: Fri, 20 Dec 2024 09:21:23 +0000
Message-ID: <366752.patch.014b7c5cbce7@nixpkgs.nixlore.dev>
In-Reply-To: <366752@nixpkgs.nixlore.dev>
References: <366752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366752/commits/014b7c5cbce780f10caf2021d43cdf4094d6e8f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index e059d8bdf249..c5ea0e9dc59b 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   final: prev: {
     pname = "nimble";
-    version = "0.16.3";
+    version = "0.16.4";
 
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "nimble";
       rev = "v${final.version}";
-      hash = "sha256-1tO/6sKPjmu9B6/cF00DeY/mnUHi2Y+hTEZ3WCqKoGw=";
+      hash = "sha256-ASodRov4rO/IhjQRRdqVnLWMG1voXWM9F6R6VJd9qkM=";
       fetchSubmodules = true;
     };
 
