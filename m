From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ell: enable debug info
Date: Fri, 04 Oct 2024 15:13:41 +0000
Message-ID: <346447.patch.326c1be15a54@nixpkgs.nixlore.dev>
In-Reply-To: <346447@nixpkgs.nixlore.dev>
References: <346447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346447/commits/326c1be15a549a3613380e7b1fbe0f6779622e59
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ell/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/ell/default.nix b/pkgs/os-specific/linux/ell/default.nix
index 651493746361..5cea6f1266b9 100644
--- a/pkgs/os-specific/linux/ell/default.nix
+++ b/pkgs/os-specific/linux/ell/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   version = "0.67";
 
   outputs = [ "out" "dev" ];
+  separateDebugInfo = true;
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/libs/ell/ell.git";
