From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl88x2bu: unstable-2023-09-24 -> unstable-2023-11-29
Date: Mon, 15 Jan 2024 16:48:17 +0000
Message-ID: <281172.patch.79ca6f5e306a@nixpkgs.nixlore.dev>
In-Reply-To: <281172@nixpkgs.nixlore.dev>
References: <281172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281172/commits/79ca6f5e306a80cbbb98cc8a2e0a057fa068c697
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes:

,----
| cd2b6cb update docs
| e81b14f Merge pull request #193 from misha4gps/main
| f262b80 added support for rhel8.9
| f632e68 update docs
| c7fd4eb Merge pull request #192 from misha4gps/main
| dcc8870 added support for rhel9.3
| 305a912 cleanup support for kernel 6.7
| 3345192 flags for gcc-13
| 157e7a0 repair support for kernel 6.7
| 27684ce repair support for kernel 6.7
| fa31f05 support kernel 6.7
| 05b1288 update docs and scripts
`----

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index 73b098894b98..edb2feed6c61 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "${kernel.version}-unstable-2023-09-24";
+  version = "${kernel.version}-unstable-2023-11-29";
 
   src = fetchFromGitHub {
     owner = "morrownr";
     repo = "88x2bu-20210702";
-    rev = "888ba1b309e6258a736ef5c37a68836cd0ea5517";
-    sha256 = "sha256-oLRGRKUNTmIw+Zn23TArGumo24AIH2YEMpnStyXBNw8=";
+    rev = "cd2b6cbd9c8fbfebee8a1f28fab8e4434450456c";
+    sha256 = "sha256-t1lLJSEDzY2zvgcKYaxUq/umrlLpxu4+4zWmG8R0Wz4=";
   };
 
   hardeningDisable = [ "pic" ];
