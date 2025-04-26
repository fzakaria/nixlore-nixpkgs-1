From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-cli: 2.30.3 -> 2.31.0-beta.01
Date: Sat, 26 Apr 2025 09:54:19 +0000
Message-ID: <401986.patch.8a17ac7e523d@nixpkgs.nixlore.dev>
In-Reply-To: <401986@nixpkgs.nixlore.dev>
References: <401986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401986/commits/8a17ac7e523d1e6ece7ae290e824bd4ee3ad356a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index dc1b94fb24df..c8ff8d815287 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -23,13 +23,13 @@ let
     if extension == "zip" then fetchzip args else fetchurl args;
 
   pname = "1password-cli";
-  version = "2.30.3";
+  version = "2.31.0-beta.01";
   sources = rec {
-    aarch64-linux = fetch "linux_arm64" "sha256-dXhmRl48Uk4T4947Dwz6ZkaRkZlmcADXKt/m6d1VNe8=" "zip";
-    i686-linux = fetch "linux_386" "sha256-+B4fZ41DBe9TnIHOntBQDAvTYOckVwK5B+wwsIU6fAI=" "zip";
-    x86_64-linux = fetch "linux_amd64" "sha256-MsBSjJi7hJbS1wU3lVeywRrhGAZkoqxRb4FTg8fFN00=" "zip";
+    aarch64-linux = fetch "linux_arm64" "sha256-T0T55UMvzPY4T4nWAgaLDxEMZ/50B1gv8GOZpTFcOnE=" "zip";
+    i686-linux = fetch "linux_386" "sha256-358y8jx81sVim+wmdLeJky8MWB+CSSIUNyG2s10qi+0=" "zip";
+    x86_64-linux = fetch "linux_amd64" "sha256-LffQMv4XiVg23v3UMexPfzT/NCcoErasWBb1lfJN/fY=" "zip";
     aarch64-darwin =
-      fetch "apple_universal" "sha256-RVng7huZfRRR99TLKwmmun6woSiIhM5YnaEfWgdPJr4="
+      fetch "apple_universal" "sha256-m+97xV1qJ8zP0Ics28UuvQycVaZKIhFaRiw4uKX5yjo="
         "pkg";
     x86_64-darwin = aarch64-darwin;
   };
