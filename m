From: "Brian Brunner" <brian.brunner.bb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poptracker: 0.27.0 -> 0.29.0
Date: Mon, 30 Dec 2024 18:24:01 +0000
Message-ID: <369461.patch.2686a5a2d983@nixpkgs.nixlore.dev>
In-Reply-To: <369461@nixpkgs.nixlore.dev>
References: <369461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369461/commits/2686a5a2d983fd929feeca0ef3841dc8a97c9553
X-GitHub-Login: Briaoeuidhtns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poptracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
index 3c5bef6af15c..b0b6f93f9d5e 100644
--- a/pkgs/by-name/po/poptracker/package.nix
+++ b/pkgs/by-name/po/poptracker/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "poptracker";
-  version = "0.27.0";
+  version = "0.29.0";
 
   src = fetchFromGitHub {
     owner = "black-sliver";
     repo = "PopTracker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Tz3rVbaHw5RfFKuLih4BEEnn3uNeLrtDQpBD2yYUzkM=";
+    hash = "sha256-rkEaq8YLt0NhspXVgEqZ/9FF7GDlTU5fKgWGXeA6UX4=";
     fetchSubmodules = true;
   };
 
