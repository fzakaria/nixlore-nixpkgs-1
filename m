From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zprint: 1.2.9 -> 1.3.0
Date: Wed, 14 May 2025 18:47:41 +0000
Message-ID: <407114.patch.dd3e2f04035e@nixpkgs.nixlore.dev>
In-Reply-To: <407114@nixpkgs.nixlore.dev>
References: <407114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407114/commits/dd3e2f04035ebc8c10ac32d5b44d5b8174d3a0dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zp/zprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zp/zprint/package.nix b/pkgs/by-name/zp/zprint/package.nix
index d1e41f5bb1f2..39e105697bbf 100644
--- a/pkgs/by-name/zp/zprint/package.nix
+++ b/pkgs/by-name/zp/zprint/package.nix
@@ -8,11 +8,11 @@
 
 buildGraalvmNativeImage rec {
   pname = "zprint";
-  version = "1.2.9";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://github.com/kkinnear/${pname}/releases/download/${version}/${pname}-filter-${version}";
-    sha256 = "sha256-4gSGD7Jiu1mqyPMoQrrPT60EFXs7ySfjpT9wSyhp3ig=";
+    sha256 = "sha256-0ogZkC8j+ja0aWvFgNhygof4GZ78aqQA75lRxYfu6do=";
   };
 
   extraNativeImageBuildArgs = [
