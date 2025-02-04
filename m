From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk-11.0: drop llvm 12
Date: Tue, 04 Feb 2025 06:30:27 +0000
Message-ID: <379275.patch.19b27fa2b23e@nixpkgs.nixlore.dev>
In-Reply-To: <379275@nixpkgs.nixlore.dev>
References: <379275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379275/commits/19b27fa2b23e8ce1d8b178b146220642440b9a43
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index 8f283c6bec54..ad674e72c425 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -257,7 +257,6 @@ lib.genAttrs [
   inherit (pkgs)
     callPackage
     stdenv
-    llvmPackages_12
     llvmPackages_13
     llvmPackages_14
     llvmPackages_15
