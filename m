From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpifileutils: 0.11.1 -> 0.12
Date: Thu, 20 Feb 2025 05:17:22 +0000
Message-ID: <383557.patch.39c24c146055@nixpkgs.nixlore.dev>
In-Reply-To: <383557@nixpkgs.nixlore.dev>
References: <383557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383557/commits/39c24c1460555481dc201bdd714a81318f9394d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpifileutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpifileutils/package.nix b/pkgs/by-name/mp/mpifileutils/package.nix
index e72da7d2aff4..6011e6d26d3b 100644
--- a/pkgs/by-name/mp/mpifileutils/package.nix
+++ b/pkgs/by-name/mp/mpifileutils/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mpifileutils";
-  version = "0.11.1";
+  version = "0.12";
 
   src = fetchFromGitHub {
     owner = "hpc";
     repo = "mpifileutils";
     rev = "v${version}";
-    hash = "sha256-3nls82awMMCwlfafsOy3AY8OvT9sE+BvvsDOY14YvQc=";
+    hash = "sha256-WnjStOLWP/VsZyl2wPqR1Q+YqlJQRCQ4R50uOyqkWuM=";
   };
 
   outputs = [
