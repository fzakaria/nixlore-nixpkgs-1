From: "Adam Dinwoodie" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cardimpose: add pythonImportsCheck
Date: Mon, 09 Dec 2024 22:20:37 +0000
Message-ID: <363750.patch.247078a22e2c@nixpkgs.nixlore.dev>
In-Reply-To: <363750@nixpkgs.nixlore.dev>
References: <363750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363750/commits/247078a22e2c836b12b200605143fe78e8db77bc
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/development/python-modules/cardimpose/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
index 2534ca7a01e1..fc4382b2af3b 100644
--- a/pkgs/development/python-modules/cardimpose/default.nix
+++ b/pkgs/development/python-modules/cardimpose/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
 
   dependencies = [ pymupdf ];
 
+  pythonImportsCheck = [ "cardimpose" ];
+
   meta = {
     mainProgram = "cardimpose";
     description = "Library for imposing PDF files";
