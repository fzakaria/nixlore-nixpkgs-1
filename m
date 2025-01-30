From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semodule-utils: 3.7 -> 3.8
Date: Thu, 30 Jan 2025 03:02:57 +0000
Message-ID: <377877.patch.0f83e1583625@nixpkgs.nixlore.dev>
In-Reply-To: <377877@nixpkgs.nixlore.dev>
References: <377877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377877/commits/0f83e158362586b28adc60fb73dd2c5c57d33dce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semodule-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/semodule-utils/package.nix b/pkgs/by-name/se/semodule-utils/package.nix
index 9c9343ead745..862a70334dd4 100644
--- a/pkgs/by-name/se/semodule-utils/package.nix
+++ b/pkgs/by-name/se/semodule-utils/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "semodule-utils";
-  version = "3.7";
+  version = "3.8";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
     url = "${se_url}/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-2wZBrq/v7EZhLHwt3TPvEGC7chzmSELSqWwz3dtesXY=";
+    sha256 = "sha256-QwVTfN/DOFUoA+MsSuMGWlqo99rCI7qDQxzWoIGcwCk=";
   };
 
   buildInputs = [ libsepol ];
