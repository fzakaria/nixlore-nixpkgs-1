From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ledfx: fix formatting
Date: Tue, 13 Feb 2024 13:14:04 +0000
Message-ID: <288543.patch.46812072e8d7@nixpkgs.nixlore.dev>
In-Reply-To: <288543@nixpkgs.nixlore.dev>
References: <288543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288543/commits/46812072e8d7b4416f94d8f546a9dbc7a8856d99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/applications/audio/ledfx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ledfx/default.nix b/pkgs/applications/audio/ledfx/default.nix
index 04380e22fdbf..e4c9272ba2f8 100644
--- a/pkgs/applications/audio/ledfx/default.nix
+++ b/pkgs/applications/audio/ledfx/default.nix
@@ -6,7 +6,7 @@
 python3.pkgs.buildPythonPackage rec {
   pname = "ledfx";
   version = "2.0.93";
-  pyproject= true;
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
