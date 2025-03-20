From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.tappy: remove sfrijters as maintainer
Date: Thu, 20 Mar 2025 20:36:23 +0000
Message-ID: <391655.patch.51568be07d3e@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/51568be07d3ec7c03b912464a2cb48f0e6e80c7d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this package when it was a direct dependency for a package I used,
but it is now a load bearing package and hard to test and maintain.
---
 pkgs/development/python-modules/tappy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tappy/default.nix b/pkgs/development/python-modules/tappy/default.nix
index a31bb123d129..670e29f69238 100644
--- a/pkgs/development/python-modules/tappy/default.nix
+++ b/pkgs/development/python-modules/tappy/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     changelog = "https://tappy.readthedocs.io/en/latest/releases.html";
     mainProgram = "tappy";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ sfrijters ];
+    maintainers = with maintainers; [ ];
   };
 }
