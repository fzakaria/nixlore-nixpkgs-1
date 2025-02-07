From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ephemeralpg: 3.3 -> 3.4
Date: Fri, 07 Feb 2025 12:44:53 +0000
Message-ID: <380082.patch.2280309e1c07@nixpkgs.nixlore.dev>
In-Reply-To: <380082@nixpkgs.nixlore.dev>
References: <380082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380082/commits/2280309e1c07295b72f3ffea672cd9667ceea324
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/ephemeralpg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/ephemeralpg/package.nix b/pkgs/by-name/ep/ephemeralpg/package.nix
index 59ddbab10ec8..0bd24ea7e473 100644
--- a/pkgs/by-name/ep/ephemeralpg/package.nix
+++ b/pkgs/by-name/ep/ephemeralpg/package.nix
@@ -8,10 +8,10 @@
 }:
 stdenv.mkDerivation rec {
   pname = "ephemeralpg";
-  version = "3.3";
+  version = "3.4";
   src = fetchurl {
     url = "https://eradman.com/ephemeralpg/code/${pname}-${version}.tar.gz";
-    hash = "sha256-pVQrfSpwJnxCRXAUpZQZsb0Z/wlLbjdaYmhVevgHrgo=";
+    hash = "sha256-IwAIJFW/ahDXGgINi4N9mG3XKw74JXK6+SLxGMZ8tS0=";
   };
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
