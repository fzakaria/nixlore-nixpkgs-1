From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel-hardening-checker: 0.6.6 -> 0.6.10
Date: Sat, 30 Nov 2024 14:56:28 +0000
Message-ID: <360454.patch.689e9d8ef898@nixpkgs.nixlore.dev>
In-Reply-To: <360454@nixpkgs.nixlore.dev>
References: <360454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360454/commits/689e9d8ef898b8588764b707a5c1d5d1d4da9108
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kernel-hardening-checker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kernel-hardening-checker/package.nix b/pkgs/by-name/ke/kernel-hardening-checker/package.nix
index 345d65dd3598..4a527455d958 100644
--- a/pkgs/by-name/ke/kernel-hardening-checker/package.nix
+++ b/pkgs/by-name/ke/kernel-hardening-checker/package.nix
@@ -5,13 +5,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "kernel-hardening-checker";
-  version = "0.6.6";
+  version = "0.6.10";
 
   src = fetchFromGitHub {
     owner = "a13xp0p0v";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-xpVazB9G0cdc0GglGpna80EWHZXfTd5mc5mTvvvoPfE=";
+    hash = "sha256-gxDaOb14jFezxe/qHZF3e52o7obVL0WMIKxwIj3j5QY=";
   };
 
   meta = with lib; {
