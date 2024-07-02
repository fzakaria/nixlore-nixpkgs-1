From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: 24.22.29735.20 -> 24.22.29735.21
Date: Tue, 02 Jul 2024 07:56:28 +0000
Message-ID: <323968.patch.71ba59d853bf@nixpkgs.nixlore.dev>
In-Reply-To: <323968@nixpkgs.nixlore.dev>
References: <323968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323968/commits/71ba59d853bf5fc87b7f1e8dec7e9251f174063c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/intel-compute-runtime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/intel-compute-runtime/default.nix b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
index 331e69c84bd0..8387963bb0d2 100644
--- a/pkgs/os-specific/linux/intel-compute-runtime/default.nix
+++ b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-compute-runtime";
-  version = "24.22.29735.20";
+  version = "24.22.29735.21";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     rev = version;
-    hash = "sha256-M+buuVTd0w1Js6eDKln+LFhQgeNU4KCbN6vK8PyUdG8=";
+    hash = "sha256-hyHsp3UYEKwQH2GmT9ETFIjlQkLtMj7Jo4fA3BFX8EY=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
