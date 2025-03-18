From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add mainProgram for the 2 remarshal packages
Date: Tue, 18 Mar 2025 09:25:17 +0000
Message-ID: <390902.patch.ec4f981319bf@nixpkgs.nixlore.dev>
In-Reply-To: <390902@nixpkgs.nixlore.dev>
References: <390902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390902/commits/ec4f981319bf0e57477b71cbbe7e40f13439dda1
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remarshal_0_17/package.nix            | 1 +
 pkgs/development/python-modules/remarshal/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
index 97a39d340fcd..112df133fcd0 100644
--- a/pkgs/by-name/re/remarshal_0_17/package.nix
+++ b/pkgs/by-name/re/remarshal_0_17/package.nix
@@ -58,5 +58,6 @@ pythonPackages.buildPythonApplication rec {
     license = licenses.mit;
     homepage = "https://github.com/dbohdan/remarshal";
     maintainers = with maintainers; [ hexa ];
+    mainProgram = "remarshal";
   };
 }
diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
index 3889396c5d9f..45b745d0f887 100644
--- a/pkgs/development/python-modules/remarshal/default.nix
+++ b/pkgs/development/python-modules/remarshal/default.nix
@@ -53,5 +53,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     homepage = "https://github.com/dbohdan/remarshal";
     maintainers = with maintainers; [ offline ];
+    mainProgram = "remarshal";
   };
 }
