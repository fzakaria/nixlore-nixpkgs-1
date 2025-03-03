From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonplus: 0.4.23 -> 0.4.24
Date: Mon, 03 Mar 2025 12:50:20 +0000
Message-ID: <386710.patch.06a515e144c3@nixpkgs.nixlore.dev>
In-Reply-To: <386710@nixpkgs.nixlore.dev>
References: <386710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386710/commits/06a515e144c3c3d1d92dc2c5181485600bc2e3df
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vysp3r/ProtonPlus/compare/v0.4.23...v0.4.24

Changelog: https://github.com/Vysp3r/ProtonPlus/releases/tag/v0.4.24
(cherry picked from commit 12f61a1118d61b4c16a296c51767b2fb5642a60a)
---
 pkgs/by-name/pr/protonplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protonplus/package.nix b/pkgs/by-name/pr/protonplus/package.nix
index 9e38380dbb2a..352fb91dfb21 100644
--- a/pkgs/by-name/pr/protonplus/package.nix
+++ b/pkgs/by-name/pr/protonplus/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "protonplus";
-  version = "0.4.23";
+  version = "0.4.24";
 
   src = fetchFromGitHub {
     owner = "Vysp3r";
     repo = "protonplus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-axVtURzMLPv+CgDJZj/TM4sfysW+GJWZ+MEe9Z6DhHE=";
+    hash = "sha256-nmwdXcd5V8gbq96Cen5494429JvKXgYBuQgCgMrhuWk=";
   };
 
   nativeBuildInputs = [
