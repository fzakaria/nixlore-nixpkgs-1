From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.hsa-amd-aqlprofile-bin: 5.7.1 -> 5.7.2
Date: Sun, 19 Nov 2023 13:01:42 +0000
Message-ID: <268493.patch.d9310680f04c@nixpkgs.nixlore.dev>
In-Reply-To: <268493@nixpkgs.nixlore.dev>
References: <268493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268493/commits/d9310680f04c0fa5f3c83428dfc02418f9555d1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix b/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix
index 8bd479c5c245..fca2098bca43 100644
--- a/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix
+++ b/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hsa-amd-aqlprofile-bin";
-  version = "5.7.1";
+  version = "5.7.2";
 
   src = fetchurl {
-    url = "https://repo.radeon.com/rocm/apt/5.7.1/pool/main/h/hsa-amd-aqlprofile/hsa-amd-aqlprofile_1.0.0.50701.50701-98~22.04_amd64.deb";
-    hash = "sha256-LWAtZ0paJW8lhE+QAMwq2l8wM+96bxk5rNWyQXTc9Vo=";
+    url = "https://repo.radeon.com/rocm/apt/5.7.2/pool/main/h/hsa-amd-aqlprofile/hsa-amd-aqlprofile_1.0.0.50702.50702-110~22.04_amd64.deb";
+    hash = "sha256-v9LZ9JnGJCNocQM3PhIGPZaXBcQYZ7+85aHvm5geEUI=";
   };
 
   nativeBuildInputs = [ dpkg ];
