From: "XBagon" <xbagon@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bottles-unwrapped: add XBagon to maintainers
Date: Sat, 17 May 2025 09:27:50 +0000
Message-ID: <407856.patch.088b20ea1264@nixpkgs.nixlore.dev>
In-Reply-To: <407856@nixpkgs.nixlore.dev>
References: <407856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407856/commits/088b20ea1264ed973aa64f3261ec4e9fc85fba49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6c9c226f119d6c6b2110be91976a12f9334deb1)
---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 62b3b2af8ab5..1db12eea85e0 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -132,6 +132,7 @@ python3Packages.buildPythonApplication rec {
       psydvl
       shamilton
       Gliczy
+      XBagon
     ];
     platforms = lib.platforms.linux;
     mainProgram = "bottles";
