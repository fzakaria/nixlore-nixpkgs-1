From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] edencommon: 2025.02.03.00 -> 2025.02.10.00
Date: Thu, 20 Feb 2025 03:44:44 +0000
Message-ID: <383547.patch.372ef2c340fc@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/372ef2c340fc0d5bde082a351f73431c10b729c3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookexperimental/edencommon/compare/refs/tags/v2025.02.03.00...v2025.02.10.00
---
 pkgs/by-name/ed/edencommon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
index c2664d663b85..95e31de10e53 100644
--- a/pkgs/by-name/ed/edencommon/package.nix
+++ b/pkgs/by-name/ed/edencommon/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edencommon";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   outputs = [
     "out"
