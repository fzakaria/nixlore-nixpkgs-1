From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxd-ui: 0.16 -> 0.18
Date: Fri, 18 Apr 2025 18:50:28 +0000
Message-ID: <399821.patch.fbdfbc653c4b@nixpkgs.nixlore.dev>
In-Reply-To: <399821@nixpkgs.nixlore.dev>
References: <399821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399821/commits/fbdfbc653c4b4951b20c82c8be5c58261666be10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxd-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lx/lxd-ui/package.nix b/pkgs/by-name/lx/lxd-ui/package.nix
index d7ef2ec7c328..563dae5bb3b5 100644
--- a/pkgs/by-name/lx/lxd-ui/package.nix
+++ b/pkgs/by-name/lx/lxd-ui/package.nix
@@ -12,18 +12,18 @@
 
 stdenv.mkDerivation rec {
   pname = "lxd-ui";
-  version = "0.16";
+  version = "0.18";
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "lxd-ui";
     tag = version;
-    hash = "sha256-JVozXgAu0rTjO9aNzKMzzoGYL09lRzNI5qcjDfRaMnE=";
+    hash = "sha256-jlMymRR9bQ7xjXNXnebsq+5l0xox53w6e32NRYztXlM=";
   };
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-Z/C0QgqxBWob6KIWuU8PACkTKuAhTrJzod9WNXTO8Zs=";
+    hash = "sha256-2xC4YjLdzfqRuLrZmO/4GBlTutwMTuti4VSxIPi5BEQ=";
   };
 
   nativeBuildInputs = [
