From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook_sgml_dtd: fix unreachable source
Date: Sat, 24 May 2025 21:15:05 +0000
Message-ID: <410630.patch.edad5c9a66aa@nixpkgs.nixlore.dev>
In-Reply-To: <410630@nixpkgs.nixlore.dev>
References: <410630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410630/commits/edad5c9a66aa9fca08759f128651dc980f414eb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 817b9f692dca44d728e5ad431875e6df63977840)
---
 pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
index 4a106db44057..d20313d7e237 100644
--- a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
+++ b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
@@ -13,7 +13,7 @@ let
   };
 
   isoents = fetchurl {
-    url = "http://www.oasis-open.org/cover/ISOEnts.zip";
+    url = "https://web.archive.org/web/20250220122223/http://xml.coverpages.org/ISOEnts.zip";
     sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
   };
 
