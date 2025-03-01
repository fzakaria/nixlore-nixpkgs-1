From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tappy: remove sfrijters as maintainer
Date: Sat, 01 Mar 2025 16:47:31 +0000
Message-ID: <386142.patch.51568be07d3e@nixpkgs.nixlore.dev>
In-Reply-To: <386142@nixpkgs.nixlore.dev>
References: <386142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386142/commits/51568be07d3ec7c03b912464a2cb48f0e6e80c7d
X-GitHub-Login: SFrijters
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
