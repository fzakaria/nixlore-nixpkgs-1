From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publicsuffix-list: 0-unstable-2024-12-06 -> 0-unstable-2024-12-24
Date: Sat, 28 Dec 2024 10:14:55 +0000
Message-ID: <368778.patch.4bafb2cb0428@nixpkgs.nixlore.dev>
In-Reply-To: <368778@nixpkgs.nixlore.dev>
References: <368778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368778/commits/4bafb2cb042801ab290dc818ef4b514da6124b15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publicsuffix-list/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/publicsuffix-list/package.nix b/pkgs/by-name/pu/publicsuffix-list/package.nix
index f2737b1a28b9..9cd87b629e46 100644
--- a/pkgs/by-name/pu/publicsuffix-list/package.nix
+++ b/pkgs/by-name/pu/publicsuffix-list/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "publicsuffix-list";
-  version = "0-unstable-2024-12-06";
+  version = "0-unstable-2024-12-24";
 
   src = fetchFromGitHub {
     owner = "publicsuffix";
     repo = "list";
-    rev = "d94154e5222aa000f70def82b9711df88b4612d9";
-    hash = "sha256-Cdrut2plOpItOdvgdYl7B7f9FqfVRzOmseUs9XAFnfM=";
+    rev = "f229d7f87051bb6197b315f42adae05cb68e33b5";
+    hash = "sha256-6g9XHrBl1rrOnY9CRi0W64/dKOhIJYRr9zXVNgXXex0=";
   };
 
   dontBuild = true;
