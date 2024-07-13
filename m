From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pysolfc: 2.21.0 -> 3.0.0
Date: Sat, 13 Jul 2024 20:59:17 +0000
Message-ID: <326917.patch.6443d5e31f07@nixpkgs.nixlore.dev>
In-Reply-To: <326917@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917/commits/6443d5e31f072f59e62aba0def142d4af53d04c0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pysolfc/sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pysolfc/sources.nix b/pkgs/by-name/py/pysolfc/sources.nix
index 2ea72b45b09c..306bb2b1f884 100644
--- a/pkgs/by-name/py/pysolfc/sources.nix
+++ b/pkgs/by-name/py/pysolfc/sources.nix
@@ -8,12 +8,12 @@
   pysolfc = let
     self = {
       pname = "pysolfc";
-      version = "2.21.0";
+      version = "3.0.0";
       src = fetchFromGitHub {
         owner = "shlomif";
         repo = "PysolFC";
         rev = "pysolfc-${self.version}";
-        hash = "sha256-2/a78Hbjn/okDyVs8f4rr7cS/nqwfcqDqdzvmggDv3g=";
+        hash = "sha256-i87sx4ir+XWk7RxF9B/R4DoOcZLVN3L1INF4hAnxWyQ=";
       };
     };
   in
@@ -22,10 +22,10 @@
   cardsets = let
     self = {
       pname = "pysolfc-cardsets";
-      version = "2.2";
+      version = "3.0";
       src = fetchzip {
         url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-${self.version}.tar.bz2";
-        hash = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
+        hash = "sha256-UP0dQjoZJg+iSKVOrWbkLj1KCzMWws8ZBVSBLly1a/Y=";
       };
     };
   in
