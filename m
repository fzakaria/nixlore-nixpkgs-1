From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonivox: 3.6.15 -> 3.6.16
Date: Sun, 13 Apr 2025 13:31:11 +0000
Message-ID: <398361.patch.1050d0719294@nixpkgs.nixlore.dev>
In-Reply-To: <398361@nixpkgs.nixlore.dev>
References: <398361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398361/commits/1050d071929463adb7ae9b548263ad9f51a47c97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonivox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonivox/package.nix b/pkgs/by-name/so/sonivox/package.nix
index 717f8eefa752..b2ddbd4deed3 100644
--- a/pkgs/by-name/so/sonivox/package.nix
+++ b/pkgs/by-name/so/sonivox/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sonivox";
-  version = "3.6.15";
+  version = "3.6.16";
 
   src = fetchFromGitHub {
     owner = "pedrolcl";
     repo = "sonivox";
     rev = "v${version}";
-    hash = "sha256-k+EhhLFp+ehptjDS8ZHvo5tfFxmSCA2lFTjkWFLi+cs=";
+    hash = "sha256-2OWlm1GZI08OeiG3AswRyvguv9MUYo1dLo6QUPr3r3s=";
   };
 
   nativeBuildInputs = [ cmake ];
