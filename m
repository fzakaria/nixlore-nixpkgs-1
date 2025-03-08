From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jp-zip-codes: 0-unstable-2025-02-01 -> 0-unstable-2025-03-01
Date: Sat, 08 Mar 2025 12:59:18 +0000
Message-ID: <388198.patch.d57ea7fe181f@nixpkgs.nixlore.dev>
In-Reply-To: <388198@nixpkgs.nixlore.dev>
References: <388198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388198/commits/d57ea7fe181f09f76fa5e0ce988257888297369c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jp-zip-codes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jp/jp-zip-codes/package.nix b/pkgs/by-name/jp/jp-zip-codes/package.nix
index ec43031235eb..c36c53af3f71 100644
--- a/pkgs/by-name/jp/jp-zip-codes/package.nix
+++ b/pkgs/by-name/jp/jp-zip-codes/package.nix
@@ -7,15 +7,15 @@
 
 stdenvNoCC.mkDerivation {
   pname = "jp-zip-code";
-  version = "0-unstable-2025-02-01";
+  version = "0-unstable-2025-03-01";
 
   # This package uses a mirror as the source because the
   # original provider uses the same URL for updated content.
   src = fetchFromGitHub {
     owner = "musjj";
     repo = "jp-zip-codes";
-    rev = "2fdcd4f4c00a90de1dacfe16644bbaadbfd377aa";
-    hash = "sha256-i81TzPrhHE3wZdq/HJGnTsvmo/clWCYO74hJf9hMxs4=";
+    rev = "82ea5a76dfaf43da8b838f20827ea535e37bd44c";
+    hash = "sha256-DhQlbYgy+p1FZ2a/PxbauQ4UGR83Q64A2a3bn/yWD6Y=";
   };
 
   installPhase = ''
