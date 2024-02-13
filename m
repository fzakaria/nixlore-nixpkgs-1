From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ariadne: reset rev
Date: Tue, 13 Feb 2024 13:06:51 +0000
Message-ID: <288540.patch.65272c4dd7b9@nixpkgs.nixlore.dev>
In-Reply-To: <288540@nixpkgs.nixlore.dev>
References: <288540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288540/commits/65272c4dd7b9587f9c1782ec8e69f19230451972
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tag was fixed by upstream
---
 pkgs/development/python-modules/ariadne/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ariadne/default.nix b/pkgs/development/python-modules/ariadne/default.nix
index d76afdfcb0af..65b65c8643ec 100644
--- a/pkgs/development/python-modules/ariadne/default.nix
+++ b/pkgs/development/python-modules/ariadne/default.nix
@@ -26,9 +26,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mirumee";
     repo = "ariadne";
-    # https://github.com/mirumee/ariadne/issues/1157
-    #rev = "refs/tags/${version}";
-    rev = "refs/tags/022.0";
+    rev = "refs/tags/${version}";
     hash = "sha256-GMBtW2gZbF1m0BrKhYEkSaZYt5tIGmP/ipy6WC1H1pg=";
   };
 
