From: "Nicodemus Paradiso" <hi@nicodemus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Add self as maintainer
Date: Wed, 21 May 2025 21:58:35 +0000
Message-ID: <409562.patch.4e0b496d795c@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/4e0b496d795c849661b59361f7e0a0f5c2f1e1d6
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 13 +++++++++++++
 pkgs/by-name/ni/niimprint/package.nix |  2 +-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7628b396dff5..2a690644ffe9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17539,6 +17539,12 @@
     githubId = 8214542;
     name = "Nicolò Balzarotti";
   };
+  nicodemus26 = {
+    email = "nicodemus26@gmail.com";
+    github = "nicodemus26";
+    githubId = 58434;
+    name = "Nicodemus Paradiso";
+  };
   nicolas-goudry = {
     email = "goudry.nicolas@gmail.com";
     github = "nicolas-goudry";
@@ -17559,6 +17565,13 @@
     name = "nicoo";
     keys = [ { fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C"; } ];
   };
+  nicodemus26 = {
+    email = "hi@nicodemus.dev";
+    github = "nicodemus26";
+    githubId = 58434;
+    name = "Nicodemus Paradiso";
+    keys = [ { fingerprint = "5F59 D92C 686F 3812 5510 1040 285E 8D1B D1B5 FC10" ; } ];
+  };
   nidabdella = {
     name = "Mohamed Nidabdella";
     email = "nidabdella.mohamed@gmail.com";
diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
index 225831097a7f..8be5a8af768b 100644
--- a/pkgs/by-name/ni/niimprint/package.nix
+++ b/pkgs/by-name/ni/niimprint/package.nix
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonPackage rec {
     description = "A command line tool to print to Niimbot label printers";
     homepage = "https://github.com/AndBondStyle/niimprint";
     license = licenses.mit; # Repository appears to use MIT license
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ nicodemus26 ];
     platforms = platforms.all;
   };
 }
