From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: 25.22.33944.8 -> 25.22.33944.12
Date: Mon, 14 Jul 2025 00:09:52 +0000
Message-ID: <424959.patch.06fbaa61839b@nixpkgs.nixlore.dev>
In-Reply-To: <424959@nixpkgs.nixlore.dev>
References: <424959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424959/commits/06fbaa61839b899a3b728b53f858f2d2bdc11bc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index c0fe30683db0..4d329dfbd4f8 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-compute-runtime";
-  version = "25.22.33944.8";
+  version = "25.22.33944.12";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     tag = version;
-    hash = "sha256-Sz9ELQkSq6CQOfoTlzJoUzj/GuHwQMgtUjmC0P2uzro=";
+    hash = "sha256-0xZWyjwki8fhAGSR/Vq7L4U+UMKsfqDZcF1K1cLnjvo=";
   };
 
   nativeBuildInputs = [
