From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] natural-docs: add Mop-u as a maintainer
Date: Fri, 11 Dec 2026 14:00:07 +0000
Message-ID: <600826.patch.c1bd603350d4@nixpkgs.nixlore.dev>
In-Reply-To: <600826@nixpkgs.nixlore.dev>
References: <600826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600826/commits/c1bd603350d4e7fed7257581e81555ef34f4464d
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/natural-docs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/natural-docs/package.nix b/pkgs/by-name/na/natural-docs/package.nix
index c2bcd9e429e3..e7a3741968cc 100644
--- a/pkgs/by-name/na/natural-docs/package.nix
+++ b/pkgs/by-name/na/natural-docs/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://naturaldocs.org";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.nkpvk ];
+    maintainers = [
+      lib.maintainers.nkpvk
+      lib.maintainers.Mop-u
+    ];
     mainProgram = "NaturalDocs";
   };
 })
