From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-proxy-virtwl: 0-unstable-2024-06-17 -> 0-unstable-2025-01-07
Date: Fri, 10 Jan 2025 17:27:15 +0000
Message-ID: <372711.patch.cc8de14eef9a@nixpkgs.nixlore.dev>
In-Reply-To: <372711@nixpkgs.nixlore.dev>
References: <372711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372711/commits/cc8de14eef9a601487ae9994e5da86ea9a532d17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-proxy-virtwl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
index 8af6fb067293..f7c27394d307 100644
--- a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
+++ b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
@@ -9,13 +9,13 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "wayland-proxy-virtwl";
-  version = "0-unstable-2024-06-17";
+  version = "0-unstable-2025-01-07";
 
   src = fetchFromGitHub {
     owner = "talex5";
     repo = pname;
-    rev = "1c0cd6d4f13454f0c72148b4c4a1c1e3b728205e";
-    sha256 = "sha256-E9UTq9sNBdg+ANO8b9Nga/JBD+Tt9O5QV5NQmbY6GLE=";
+    rev = "a49bb541a7b008e13be226b3aaf0c4bda795af26";
+    sha256 = "sha256-lX/ccHV1E7iAuGqTig+fvcY22qyk4ZJui17nLotaWjw=";
   };
 
   minimalOCamlVersion = "5.0";
