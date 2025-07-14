From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aravis: 0.8.35 -> 0.9.1
Date: Mon, 14 Jul 2025 10:45:53 +0000
Message-ID: <425054.patch.b329838a5cb3@nixpkgs.nixlore.dev>
In-Reply-To: <425054@nixpkgs.nixlore.dev>
References: <425054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425054/commits/b329838a5cb3c6c6e9b328488ca95b198b97767b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aravis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index a16eb1fb6600..d937a00c1de6 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -30,13 +30,13 @@ assert enableViewer -> wrapGAppsHook3 != null;
 
 stdenv.mkDerivation rec {
   pname = "aravis";
-  version = "0.8.35";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "AravisProject";
     repo = "aravis";
     tag = version;
-    hash = "sha256-RRIYZHtljZ44s1kmmUI1KMx92+PLLI/eCJRs4m0+egg=";
+    hash = "sha256-kHBK944HPOmNqdJtR13/XAoseKZX/OqEkZIJMh6oBb0=";
   };
 
   outputs = [
