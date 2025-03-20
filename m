From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngn-k: remove unused argument
Date: Thu, 20 Mar 2025 10:53:17 +0000
Message-ID: <391535.patch.9c653f0a9319@nixpkgs.nixlore.dev>
In-Reply-To: <391535@nixpkgs.nixlore.dev>
References: <391535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391535/commits/9c653f0a9319ab50acd10c797d0128e69a72e043
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index 4268f816f087..7ba248eb34ed 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, stdenvNoLibs
 , fetchFromGitea
 , runtimeShell
 }:
