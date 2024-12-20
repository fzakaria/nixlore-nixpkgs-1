From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] svg2tikz: mark as broken
Date: Fri, 20 Dec 2024 13:07:11 +0000
Message-ID: <366809.patch.0ce65f4cb45d@nixpkgs.nixlore.dev>
In-Reply-To: <366809@nixpkgs.nixlore.dev>
References: <366809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366809/commits/0ce65f4cb45d79f4ae658d085c683618dba507d9
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 368ac90b38e442bcfa49eb7bdc98a7183b182dc2)
---
 pkgs/development/python-modules/svg2tikz/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/svg2tikz/default.nix b/pkgs/development/python-modules/svg2tikz/default.nix
index d079222d53ad..5ef700eadc17 100644
--- a/pkgs/development/python-modules/svg2tikz/default.nix
+++ b/pkgs/development/python-modules/svg2tikz/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
       dotlambda
       gal_bolle
     ];
+    broken = true;
   };
 }
