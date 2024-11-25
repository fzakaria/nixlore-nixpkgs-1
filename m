From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melody: 0.19.0 -> 0.20.0
Date: Mon, 25 Nov 2024 02:55:18 +0000
Message-ID: <358873.patch.1fcc0e1569e1@nixpkgs.nixlore.dev>
In-Reply-To: <358873@nixpkgs.nixlore.dev>
References: <358873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358873/commits/1fcc0e1569e147ec9de64a92bbfbb12520f50433
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melody/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melody/package.nix b/pkgs/by-name/me/melody/package.nix
index 89316b183fdd..f7865646c891 100644
--- a/pkgs/by-name/me/melody/package.nix
+++ b/pkgs/by-name/me/melody/package.nix
@@ -2,15 +2,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "melody";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchCrate {
     pname = "melody_cli";
     inherit version;
-    hash = "sha256-sJVZ4dRP6mAx9g7iqwI3L2cMa5x4qQuzKWPXvOOq6q8=";
+    hash = "sha256-u+d16jc7GqT2aK2HzP+OXFUBkVodwcW+20sKqmxzYhk=";
   };
 
-  cargoHash = "sha256-8UWz+gYUxf2UNWZCnhQlGiSX6kPsHPlYcdl7wD3Rchs=";
+  cargoHash = "sha256-UpKv7hLPdsitZGgIegy7ZGEQcxGHGIHj2H4Ac7mG+xY=";
 
   meta = with lib; {
     description = "Language that compiles to regular expressions";
