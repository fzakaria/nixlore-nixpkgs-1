From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulnix: Make henrirosten a maintainer
Date: Fri, 13 Dec 2024 11:44:59 +0000
Message-ID: <364877.patch.53c361bd7a3f@nixpkgs.nixlore.dev>
In-Reply-To: <364877@nixpkgs.nixlore.dev>
References: <364877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364877/commits/53c361bd7a3f575eac7ade5d3a828e14c7f40382
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
---
 pkgs/by-name/vu/vulnix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
index 23e9c13ed400..89b361bbff78 100644
--- a/pkgs/by-name/vu/vulnix/package.nix
+++ b/pkgs/by-name/vu/vulnix/package.nix
@@ -67,6 +67,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "vulnix";
     homepage = "https://github.com/nix-community/vulnix";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ckauhaus ];
+    maintainers = with maintainers; [ henrirosten ];
   };
 }
