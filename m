From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3.pkgs.pylsl: remove `meta.mainProgram`
Date: Sat, 15 Mar 2025 01:58:16 +0000
Message-ID: <389995.patch.c8f37ccbc50a@nixpkgs.nixlore.dev>
In-Reply-To: <389995@nixpkgs.nixlore.dev>
References: <389995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389995/commits/c8f37ccbc50aa97fbc1478aab218cb6ba508305b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation does not provide a `pylsl` binary.
---
 pkgs/development/python-modules/pylsl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylsl/default.nix b/pkgs/development/python-modules/pylsl/default.nix
index 7028dfef23f3..89a728b62554 100644
--- a/pkgs/development/python-modules/pylsl/default.nix
+++ b/pkgs/development/python-modules/pylsl/default.nix
@@ -47,6 +47,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/labstreaminglayer/pylsl";
     license = licenses.mit;
     maintainers = with maintainers; [ abcsds ];
-    mainProgram = "pylsl";
   };
 }
