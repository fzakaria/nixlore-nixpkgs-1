From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr: 1.10.5.4116 -> 1.12.2.4211
Date: Mon, 01 Jan 2024 16:32:38 +0000
Message-ID: <278091.patch.3a236d83c9ae@nixpkgs.nixlore.dev>
In-Reply-To: <278091@nixpkgs.nixlore.dev>
References: <278091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278091/commits/3a236d83c9aee844a869ac3d6e8117012d000de3
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/prowlarr/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
index a2fca49db2d3..6d3b21a6bbdf 100644
--- a/pkgs/servers/prowlarr/default.nix
+++ b/pkgs/servers/prowlarr/default.nix
@@ -21,15 +21,15 @@ let
   }.${stdenv.hostPlatform.system} or unsupported;
 
   hash = {
-    aarch64-darwin = "sha256-l2HS1/HoKYf93qKxfMU80J3QOXjMRtX2A9hJm8E2Kh4=";
-    aarch64-linux = "sha256-ab5xavO2TVL1j9vqNv97bgAmQLZQJxnbam08DzdgDVE=";
-    x86_64-darwin = "sha256-nXas2i2eq7qdTFV0S+F5sPuqzSwE4qeJ+ms4fcJgZmQ=";
-    x86_64-linux = "sha256-HltmiQSJSwoW5+iEiXlJiCWwKRmuxDBcPbvOkJwLQXA=";
+    aarch64-darwin = "sha256-y9rRBxnJU5kkY7QKTxks93zD0AWI0JFDWV/rIULZr7U=";
+    aarch64-linux = "sha256-BbKpfM6AkSZWI0av+OxdDbmwwQvEd0ywNXoo5O8ODCw=";
+    x86_64-darwin = "sha256-kmSZ1vz1UvJLpsQreyaZZE3GPzhZNHPk0hhdWbDLWDs=";
+    x86_64-linux = "sha256-PKEICl81RKqG0BsnsvMltfcYqFJLhdms+0l4VpE2PvU=";
   }.${stdenv.hostPlatform.system} or unsupported;
 
 in stdenv.mkDerivation rec {
   inherit pname;
-  version = "1.10.5.4116";
+  version = "1.12.2.4211";
 
   src = fetchurl {
     url = "https://github.com/Prowlarr/Prowlarr/releases/download/v${version}/Prowlarr.master.${version}.${os}-core-${arch}.tar.gz";
