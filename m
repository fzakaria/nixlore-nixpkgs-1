From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] sphinxcontrib-nwdiag: remove davidtwco as maintainer
Date: Mon, 24 Mar 2025 14:36:09 +0000
Message-ID: <392726.patch.e4face9a11ac@nixpkgs.nixlore.dev>
In-Reply-To: <392726@nixpkgs.nixlore.dev>
References: <392726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392726/commits/e4face9a11ac00c0c89a03385f1f91f51bf6bc41
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sphinxcontrib-nwdiag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix b/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix
index 56ca8292903c..34857eb5608a 100644
--- a/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     description = "Sphinx nwdiag extension";
     homepage = "https://github.com/blockdiag/sphinxcontrib-nwdiag";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ davidtwco ];
+    maintainers = [ ];
   };
 }
