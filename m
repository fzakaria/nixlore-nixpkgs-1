From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xen: 4.19.0 -> 4.19.0-unstable-2024-11-12
Date: Tue, 12 Nov 2024 22:03:34 +0000
Message-ID: <355535.patch.e4ab3bf4d3a8@nixpkgs.nixlore.dev>
In-Reply-To: <355535@nixpkgs.nixlore.dev>
References: <355535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355535/commits/e4ab3bf4d3a80f261b2b63ff21354176525454ff
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 6f527cda1e7b..8c574d141ad4 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -5,7 +5,7 @@
 
 buildXenPackage.override { inherit python3Packages; } {
   pname = "xen";
-  version = "4.19.0";
-  rev = "026c9fa29716b0ff0f8b7c687908e71ba29cf239";
-  hash = "sha256-Q6x+2fZ4ITBz6sKICI0NHGx773Rc919cl+wzI89UY+Q=";
+  version = "4.19.0-unstable-2024-11-12";
+  rev = "251a9496485a86f302980a3f8d3c656831b5a62f";
+  hash = "sha256-kHuB6kagH3AU+Wsx4oD7HnNsZpxCu7x3v/m4/1xi6lY=";
 }
