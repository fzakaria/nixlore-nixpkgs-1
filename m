From: "NGGJamie" <6971628+NGGJamie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update vintagestory to version 1.20.1
Date: Sun, 26 Jan 2025 05:53:27 +0000
Message-ID: <376887.patch.5030ddaf3d0e@nixpkgs.nixlore.dev>
In-Reply-To: <376887@nixpkgs.nixlore.dev>
References: <376887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376887/commits/5030ddaf3d0e7d8d343db85bd9ff4d5faf5d599e
X-GitHub-Login: NGGJamie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 361550405f88..fd25c2fb20ca 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.19.8";
+  version = "1.20.1";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-R6J+ACYDQpOzJZFBizsQGOexR7lMyeoZqz9TnWxfwyM=";
+    hash = "sha256-FXguajZ/sKDbUEwkwnjBJcpz5jcM1rrVzqTLXn6TS1M=";
   };
 
   nativeBuildInputs = [
