From: "Marc Fontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/python-modules/pycsdr/default.nix
Date: Thu, 24 Apr 2025 20:57:10 +0000
Message-ID: <401555.patch.c7dcbfe9e2db@nixpkgs.nixlore.dev>
In-Reply-To: <401555@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555/commits/c7dcbfe9e2dbdeb1660f1de577dc54bc90376db6
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/development/python-modules/pycsdr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycsdr/default.nix b/pkgs/development/python-modules/pycsdr/default.nix
index aea5577f0ce6..ffdcf9189c09 100644
--- a/pkgs/development/python-modules/pycsdr/default.nix
+++ b/pkgs/development/python-modules/pycsdr/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "pycsdr" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/luarvique/pycsdr";
     description = "Bindings for the csdr library";
     license = lib.licenses.gpl3Only;
