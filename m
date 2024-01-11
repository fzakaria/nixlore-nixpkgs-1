From: "Nanotwerp" <Nanotwerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio: 5.0.11 -> 5.1.2
Date: Thu, 11 Jan 2024 11:02:19 +0000
Message-ID: <280257.patch.bc1efe021915@nixpkgs.nixlore.dev>
In-Reply-To: <280257@nixpkgs.nixlore.dev>
References: <280257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280257/commits/bc1efe021915b6c0ba26c277fb3f3c6783905ac9
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index d1540fd1cea0..b150f7812d9e 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwig-studio";
-  version = "5.0.11";
+  version = "5.1.2";
 
   src = fetchurl {
-    url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-c9bRWVWCC9hLxmko6EHgxgmghrxskJP4PQf3ld2BHoY=";
+    url = "https://downloads.bitwig.com/${version}/${pname}-${version}.deb";
+    sha256 = "sha256-ZyZSsWaD7iHR9HzZHA0HEkSR2cUuqq7hAxV/ShIt36w=";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook ];
