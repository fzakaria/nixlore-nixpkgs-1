From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carapace: 1.8.5 -> 1.8.6
Date: Sat, 12 Dec 2026 08:55:14 +0000
Message-ID: <601202.patch.36b619d83035@nixpkgs.nixlore.dev>
In-Reply-To: <601202@nixpkgs.nixlore.dev>
References: <601202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601202/commits/36b619d8303553be8b625ef6afcf52932e2c685b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carapace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/carapace/package.nix b/pkgs/by-name/ca/carapace/package.nix
index 17a109581b65..5ca9b5b14934 100644
--- a/pkgs/by-name/ca/carapace/package.nix
+++ b/pkgs/by-name/ca/carapace/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "carapace";
-  version = "1.8.5";
+  version = "1.8.6";
 
   src = fetchFromGitHub {
     owner = "carapace-sh";
     repo = "carapace-bin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VgxZcHZ61g+50ndJw2JHC5rV7z+r2FOWlWy1H6f/RTQ=";
+    hash = "sha256-1rPN0+gCKU7aPFiOb+CfgNEi+SUCBPDoIUWanw1WnFQ=";
   };
 
-  vendorHash = "sha256-zn4tKI/CW0BkoU0zSyf0LPkQO7e/FsZKIJeCiqQa/ns=";
+  vendorHash = "sha256-WT4KrMtav232mb9yBNbrizlNwK6/gGStPz27QmmN6i4=";
 
   proxyVendor = true;
 
