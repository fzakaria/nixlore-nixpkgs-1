From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ode: 0.16.5 -> 0.16.6
Date: Fri, 17 Jan 2025 10:08:23 +0000
Message-ID: <374501.patch.919561561206@nixpkgs.nixlore.dev>
In-Reply-To: <374501@nixpkgs.nixlore.dev>
References: <374501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374501/commits/91956156120622fecc38947ca02d0d0eb20a3620
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/ode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/ode/package.nix b/pkgs/by-name/od/ode/package.nix
index 75d3441b8670..cdef316b45a2 100644
--- a/pkgs/by-name/od/ode/package.nix
+++ b/pkgs/by-name/od/ode/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ode";
-  version = "0.16.5";
+  version = "0.16.6";
 
   src = fetchurl {
     url = "https://bitbucket.org/odedevs/ode/downloads/ode-${finalAttrs.version}.tar.gz";
-    hash = "sha256-uode3RZFcJWHle6qcPFIU7/DTMmHH4rd6NpH4SvVRnk=";
+    hash = "sha256-yRooxv8mUChHhKeccmo4DWr+yH7PejXDKmvgxbdFE+g=";
   };
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
