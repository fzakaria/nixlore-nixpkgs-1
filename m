From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] minio-certgen: 1.3.0 -> 1.4.0
Date: Wed, 25 Dec 2024 02:04:51 +0000
Message-ID: <368048.patch.82a9120a1733@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048/commits/82a9120a17338b0a0da4b81d2a22d20bb3b66fc2
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minio-certgen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minio-certgen/package.nix b/pkgs/by-name/mi/minio-certgen/package.nix
index 3ab53dbac9ad..05e0c8b784c3 100644
--- a/pkgs/by-name/mi/minio-certgen/package.nix
+++ b/pkgs/by-name/mi/minio-certgen/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "minio-certgen";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "certgen";
     rev = "v${version}";
-    sha256 = "sha256-bYZfQeqPqroMkqJOqHri3l7xscEK9ml/oNLVPBVSDKk=";
+    sha256 = "sha256-Fuuq48+/ry6h9iA4WBXnahJp6EP640St84Tu6B86weI=";
   };
 
   vendorHash = null;
