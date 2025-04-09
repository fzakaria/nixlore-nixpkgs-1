From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxd-ui: 0.16 -> 0.15.1
Date: Wed, 09 Apr 2025 09:10:30 +0000
Message-ID: <397312.patch.5f3ab7f42ef9@nixpkgs.nixlore.dev>
In-Reply-To: <397312@nixpkgs.nixlore.dev>
References: <397312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397312/commits/5f3ab7f42ef996c08eb0a20acf5678a8b9214342
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxd-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lx/lxd-ui/package.nix b/pkgs/by-name/lx/lxd-ui/package.nix
index d7ef2ec7c328..3728957152c2 100644
--- a/pkgs/by-name/lx/lxd-ui/package.nix
+++ b/pkgs/by-name/lx/lxd-ui/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lxd-ui";
-  version = "0.16";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "lxd-ui";
     tag = version;
-    hash = "sha256-JVozXgAu0rTjO9aNzKMzzoGYL09lRzNI5qcjDfRaMnE=";
+    hash = "sha256-P0Ja6jvW/NmUoTw5GS8gtuyYkeae2K0ifpJ31QsGAq8=";
   };
 
   offlineCache = fetchYarnDeps {
