From: "Guillaume Racicot" <dev@gracicot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vcpkg: 2024.12.16 -> 2025.01.13
Date: Tue, 11 Feb 2025 19:06:47 +0000
Message-ID: <381254.patch.df3ffb239df3@nixpkgs.nixlore.dev>
In-Reply-To: <381254@nixpkgs.nixlore.dev>
References: <381254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381254/commits/df3ffb239df3783eb69423bd2eacc4babf8f9a54
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
index 14bc32e5cc2c..41116767cbcb 100644
--- a/pkgs/by-name/vc/vcpkg/package.nix
+++ b/pkgs/by-name/vc/vcpkg/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vcpkg";
-  version = "2024.12.16";
+  version = "2025.01.13";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vcpkg";
     rev = finalAttrs.version;
-    hash = "sha256-4Xk71JPklq7qwYXPE+EzNvD5rTfPvgyV/O7nSvgjKVo=";
+    hash = "sha256-T4ihf3PC53Ch33E/MF5VR3DWKHty4PryInnkiQdHdGM=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
