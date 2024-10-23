From: "Patrick Oberdorf" <p.oberdorf@mobilistics.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddev: 1.23.4 -> 1.23.5
Date: Wed, 23 Oct 2024 15:05:27 +0000
Message-ID: <350728.patch.8a3305ea9e10@nixpkgs.nixlore.dev>
In-Reply-To: <350728@nixpkgs.nixlore.dev>
References: <350728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350728/commits/8a3305ea9e10f38b48dc7cdde89d7a86ca43026e
X-GitHub-Login: obi12341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/ddev/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
index 95aacbeb6386..e4f8f1352eb4 100644
--- a/pkgs/applications/virtualization/ddev/default.nix
+++ b/pkgs/applications/virtualization/ddev/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "ddev";
-  version = "1.23.4";
+  version = "1.23.5";
 
   src = fetchFromGitHub {
     owner = "ddev";
     repo = "ddev";
     rev = "v${version}";
-    hash = "sha256-+Ou9YbFwUVu6AqR041ngnVb9TpiO1UMph2w1zsbEMEM=";
+    hash = "sha256-1zhHiVSwSsc9CFrOV1juJPiczr0e0SYkIJrLKetul/4=";
   };
 
   vendorHash = null;
