From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian-export: 23.12.0 -> 25.3.0
Date: Sun, 24 Nov 2024 02:35:53 +0000
Message-ID: <358603.patch.e3e0287243a5@nixpkgs.nixlore.dev>
In-Reply-To: <358603@nixpkgs.nixlore.dev>
References: <358603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358603/commits/e3e0287243a577296ade48577b85691499c48df3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-export/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian-export/package.nix b/pkgs/by-name/ob/obsidian-export/package.nix
index 158dc0bf3658..23bd3524bd47 100644
--- a/pkgs/by-name/ob/obsidian-export/package.nix
+++ b/pkgs/by-name/ob/obsidian-export/package.nix
@@ -5,17 +5,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "obsidian-export";
-  version = "23.12.0";
+  version = "25.3.0";
 
   src = fetchFromGitHub {
     owner = "zoni";
     repo = "obsidian-export";
     rev = "v${version}";
-    hash = "sha256-r5G2XVV2F/Bt29gxuTZKX+KxH6RFa1hJNH3gSTi7yCU=";
+    hash = "sha256-FcySNccDVeftX5BKVwYXdufsCmG8YuFBQrbSqibbVV8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-d9CL29lc3IMpXZa7hGC17UhEJnZPZuRiy0DqWtgyjV8=";
+  cargoHash = "sha256-2rP1ks+47fI5Os7ltktPVUzvYss+KkjftrE4G0cl8XI=";
 
   meta = {
     changelog = "https://github.com/zoni/obsidian-export/blob/${src.rev}/CHANGELOG.md";
