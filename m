From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Mon, 17 Mar 2025 08:25:33 +0000
Message-ID: <390605.patch.d11605eda1df@nixpkgs.nixlore.dev>
In-Reply-To: <390605@nixpkgs.nixlore.dev>
References: <390605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390605/commits/d11605eda1df7ea937a030933fdf46697d562a85
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 5 +++++
 pkgs/by-name/is/isobiscuit/package.nix           | 2 +-
 pkgs/tools/virtualization/isobiscuit/default.nix | 2 +-
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a1da2bf562d3..c1d3eb467691 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24093,6 +24093,11 @@
     githubId = 504580;
     name = "Thibaut Robert";
   };
+  trollmii = {
+    email = "trollmii@outlook.de";
+    github = "TrollMii";
+    githubId = 140972023;
+  };
   tropf = {
     name = "tropf";
     matrix = "@tropf:matrix.org";
diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 16b6f724035d..0b14635873fe 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
     license = licenses.asl20;
-    maintainers = with maintainers; [ "TrollMii" ];
+    maintainers = with maintainers; [ trollmii ];
   };
 }
diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
index c797bf63002e..5ee3dd4d114a 100644
--- a/pkgs/tools/virtualization/isobiscuit/default.nix
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
     license = licenses.asl20;
-    maintainers = with maintainers; [ TrollMii ];
+    maintainers = with maintainers; [ trollmii ];
   };
 }
