From: "Sean Link" <sean.link@lightdeckdx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harfbuzz: ran nixpkgs-fmt
Date: Mon, 11 Dec 2023 22:56:15 +0000
Message-ID: <273663.patch.e3cbba051857@nixpkgs.nixlore.dev>
In-Reply-To: <273663@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663/commits/e3cbba0518576677dc380cb1fa8b095c210b4edd
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/harfbuzz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 88f373dd4afa..831a164916f4 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -24,7 +24,7 @@
 , gtk-doc
 , docbook-xsl-nons
 , docbook_xml_dtd_43
-# for passthru.tests
+  # for passthru.tests
 , gimp
 , gtk3
 , gtk4
