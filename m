From: "Will" <github.guidable631@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.20.3 -> 1.20.4
Date: Sat, 15 Feb 2025 02:28:24 +0000
Message-ID: <382203.patch.8fb67d0fd8f0@nixpkgs.nixlore.dev>
In-Reply-To: <382203@nixpkgs.nixlore.dev>
References: <382203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382203/commits/8fb67d0fd8f0658bc8cbdc50e64f331c57a069c7
X-GitHub-Login: HeNeugier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index ed2d596272d9..8c59ae716d33 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.20.3";
+  version = "1.20.4";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-+nEyFlLfTAOmd8HrngZOD1rReaXCXX/ficE/PCLcewg=";
+    hash = "sha256-Hgp2u/y2uPnJhAmPpwof76/woFGz4ISUXU+FIRMjMuQ=";
   };
 
   nativeBuildInputs = [
