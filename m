From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/development/python-modules/elevenlabs/default.nix
Date: Mon, 20 May 2024 09:22:47 +0000
Message-ID: <313087.patch.8bfad8ca0404@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087/commits/8bfad8ca04045fcfaf5d84db1034664991353291
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/elevenlabs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 80b104f01e5d..4a221f1172d0 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     poetry-core
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = [
     httpx
     ipython
     pydantic
