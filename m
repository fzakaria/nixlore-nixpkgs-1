From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.empy: fix license
Date: Tue, 22 Apr 2025 19:31:01 +0000
Message-ID: <400914.patch.eb6ada290ba8@nixpkgs.nixlore.dev>
In-Reply-To: <400914@nixpkgs.nixlore.dev>
References: <400914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400914/commits/eb6ada290ba80d587280b31d16180005289a0b3a
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license was changed at version 4.0.
---
 pkgs/development/python-modules/empy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/empy/default.nix b/pkgs/development/python-modules/empy/default.nix
index 347a8145ba24..abb1b361d1bd 100644
--- a/pkgs/development/python-modules/empy/default.nix
+++ b/pkgs/development/python-modules/empy/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
     description = "Templating system for Python";
     mainProgram = "em.py";
     maintainers = with maintainers; [ nkalupahana ];
-    license = licenses.lgpl21Only;
+    license = licenses.bsd3;
   };
 }
