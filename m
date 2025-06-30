From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] setuptools: CVE-2025-47273
Date: Mon, 30 Jun 2025 21:15:17 +0000
Message-ID: <421343.patch.9bb3973d0d7e@nixpkgs.nixlore.dev>
In-Reply-To: <421343@nixpkgs.nixlore.dev>
References: <421343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421343/commits/9bb3973d0d7e1ac664231d431371e6ca3b92be4e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 99d3c13fea10..82e1da1dd456 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -21,6 +21,7 @@ buildPythonPackage rec {
 
   patches = [
     ./tag-date.patch
+    ./CVE-2025-47273.patch
   ];
 
   preBuild = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
