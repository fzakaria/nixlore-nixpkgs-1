From: "Haris" <67912527+HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansible_2_16: update of patch version
Date: Thu, 16 Jan 2025 11:58:46 +0000
Message-ID: <374289.patch.1247a77ace26@nixpkgs.nixlore.dev>
In-Reply-To: <374289@nixpkgs.nixlore.dev>
References: <374289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374289/commits/1247a77ace26e16db574d13ce9d304d3d08cd0bd
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated pinned minor release of ansible 2.16 to its latest patch release
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index feff714b2c7f..af11b0d44c62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7520,10 +7520,10 @@ with pkgs;
   ansible = ansible_2_17;
   ansible_2_17 = python3Packages.toPythonApplication python3Packages.ansible-core;
   ansible_2_16 = python3Packages.toPythonApplication (python3Packages.ansible-core.overridePythonAttrs (oldAttrs: rec {
-    version = "2.16.8";
+    version = "2.16.14";
     src = oldAttrs.src.override {
       inherit version;
-      hash = "sha256-WeSqQO1azbTvm789BYkY//k/ZqFJNz2BWciilgRBC9o=";
+      hash = "sha256-gCef/9mGhrrfqjLh7HhdmKbfGy/B5Al97AWXZA10ZBU=";
     };
   }));
 
