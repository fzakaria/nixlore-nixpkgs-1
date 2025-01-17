From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskchampion-sync-server: 0.4.1-unstable-2024-08-20 -> 0.5.0
Date: Fri, 17 Jan 2025 15:30:29 +0000
Message-ID: <374576.patch.91a58602e06f@nixpkgs.nixlore.dev>
In-Reply-To: <374576@nixpkgs.nixlore.dev>
References: <374576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374576/commits/91a58602e06fa79547d96291a9ba6d7fc2a29fe9
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskchampion-sync-server/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ta/taskchampion-sync-server/package.nix b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
index 7782f7b38694..36a008ee2af7 100644
--- a/pkgs/by-name/ta/taskchampion-sync-server/package.nix
+++ b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
@@ -5,19 +5,15 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "taskchampion-sync-server";
-  version = "0.4.1-unstable-2024-08-20";
+  version = "0.5.0";
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskchampion-sync-server";
-    rev = "af918bdf0dea7f7b6e920680c947fc37b37ffffb";
-    fetchSubmodules = false;
-    hash = "sha256-BTGD7hZysmOlsT2W+gqj8+Sj6iBN9Jwiyzq5D03PDzM=";
+    tag = "v${version}";
+    hash = "sha256-uOlubcQ5LAECvQEqgUR/5aLuDGQrdHy+K6vSapACmoo=";
   };
 
-  cargoHash = "sha256-/HfkE+R8JoNGkCCNQpE/JjGSqPHvjCPnTjOFPCFfJ7A=";
-
-  # cargo tests fail when checkType="release" (default)
-  checkType = "debug";
+  cargoHash = "sha256-Erhr5NduvQyUJSSurKqcZXJe4ExP68t8ysn7hZLAgP4=";
 
   meta = {
     description = "Sync server for Taskwarrior 3";
