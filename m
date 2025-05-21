From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vmware-workstation: remove unused argument
Date: Wed, 21 May 2025 13:29:38 +0000
Message-ID: <409421.patch.e8166ecbb7aa@nixpkgs.nixlore.dev>
In-Reply-To: <409421@nixpkgs.nixlore.dev>
References: <409421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409421/commits/e8166ecbb7aa13f3d3fb9b085e749c08eecd10e7
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmware-workstation/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index ed223795814b..6cfa6d37d990 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   buildFHSEnv,
-  fetchurl,
   fetchzip,
   lib,
   zlib,
