From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.deap: add getpsyched as a maintainer
Date: Mon, 20 Nov 2023 04:04:29 +0000
Message-ID: <268633.patch.c5a900825e8b@nixpkgs.nixlore.dev>
In-Reply-To: <268633@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633/commits/c5a900825e8b7cc14f4a34770d1efc8214a0800a
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
index e904e864ce3d..ad69642a4f7b 100644
--- a/pkgs/development/python-modules/deap/default.nix
+++ b/pkgs/development/python-modules/deap/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     description = "A novel evolutionary computation framework for rapid prototyping and testing of ideas";
     homepage = "https://github.com/DEAP/deap";
     license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ psyanticy ];
+    maintainers = with maintainers; [ getpsyched psyanticy ];
   };
 }
