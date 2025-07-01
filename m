From: "Duck" <36255460+Duckuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] vintagestory: 1.20.9 -> 1.20.11
Date: Tue, 01 Jul 2025 09:08:05 +0000
Message-ID: <421434.patch.5f2e700bc515@nixpkgs.nixlore.dev>
In-Reply-To: <421434@nixpkgs.nixlore.dev>
References: <421434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421434/commits/5f2e700bc515c18eec5d6df4ea6e80ff3465363f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4196e2ce85413d7f21a7ac932bfcf0ad70d2ef01)
---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 9babd3729e7f..f2ea4e54f62f 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.20.9";
+  version = "1.20.11";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-pia2Dv0FY28nkATOk60GqiAEnZmxgZvZfvkM8U/bZzU=";
+    hash = "sha256-IOreg6j/jLhOK8jm2AgSnYQrql5R6QxsshvPs8OUcQA=";
   };
 
   nativeBuildInputs = [
