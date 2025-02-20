From: "Hollow Man" <hollowman@opensuse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-pdf-outline: change maintainer
Date: Thu, 20 Feb 2025 11:37:18 +0000
Message-ID: <383630.patch.2b35c4ddb0ac@nixpkgs.nixlore.dev>
In-Reply-To: <383630@nixpkgs.nixlore.dev>
References: <383630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383630/commits/2b35c4ddb0ac747f96d21055e9e58418e86edf21
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from `nix-julia` to `hollowman6` as agreed

Signed-off-by: Hollow Man <hollowman@opensuse.org>
---
 pkgs/by-name/md/mdbook-pdf-outline/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdbook-pdf-outline/package.nix b/pkgs/by-name/md/mdbook-pdf-outline/package.nix
index 3a15e9e04fc9..137dfe791adf 100644
--- a/pkgs/by-name/md/mdbook-pdf-outline/package.nix
+++ b/pkgs/by-name/md/mdbook-pdf-outline/package.nix
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/HollowMan6/mdbook-pdf";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ nix-julia ];
+    maintainers = with maintainers; [ hollowman6 ];
 
   };
 }
