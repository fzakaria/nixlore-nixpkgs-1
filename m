From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syspower: 0-unstable-2024-12-10 -> 0-unstable-2025-1-2
Date: Thu, 02 Jan 2025 18:18:40 +0000
Message-ID: <370325.patch.ffd89cf01fd7@nixpkgs.nixlore.dev>
In-Reply-To: <370325@nixpkgs.nixlore.dev>
References: <370325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370325/commits/ffd89cf01fd7b9bcf7650182d800b4f4fb7210f1
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syspower/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
index d7a01b8b387b..6a3922d39588 100644
--- a/pkgs/by-name/sy/syspower/package.nix
+++ b/pkgs/by-name/sy/syspower/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation {
   pname = "syspower";
-  version = "0-unstable-2024-12-10";
+  version = "0-unstable-2025-01-02";
 
   src = fetchFromGitHub {
     owner = "System64fumo";
     repo = "syspower";
-    rev = "323332b4d97a30360455682194ed35868fcbaf71";
-    hash = "sha256-obL9XUf8kONBWZoyrPvN1PWmEyQx8vMsl6KIneSjkGM=";
+    rev = "89ddffa4b41214f9a76602cd832cce18d4283fdb";
+    hash = "sha256-Qqia7JXM0LauadYoD8OCw/Yva2M+TZrhMSE8HRo8LTY=";
   };
 
   buildInputs = [
