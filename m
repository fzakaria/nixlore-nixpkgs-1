From: "XBagon" <xbagon@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bottles-unwrapped: add XBagon to maintainers
Date: Mon, 19 May 2025 13:01:10 +0000
Message-ID: <408717.patch.9e8ea59a077e@nixpkgs.nixlore.dev>
In-Reply-To: <408717@nixpkgs.nixlore.dev>
References: <408717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408717/commits/9e8ea59a077ec3de00f72b342dc9933d10364fa7
X-GitHub-Login: Gliczy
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
