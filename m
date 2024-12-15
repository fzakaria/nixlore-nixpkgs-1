From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bottles: re-order `propagatedBuildInputs`
Date: Sun, 15 Dec 2024 16:48:24 +0000
Message-ID: <365397.patch.3bb81bf81259@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397/commits/3bb81bf81259ad6c0e128ad38a4703de6c838c43
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 2046ceea2b0b..bf5714391514 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -79,21 +79,21 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs =
     with python3Packages;
     [
-      pathvalidate
-      pycurl
       pyyaml
+      pycurl
+      chardet
       requests
-      pygobject3
-      patool
       markdown
+      icoextract
+      patool
+      pathvalidate
       fvs
-      pefile
+      orjson
+      pygobject3
+      idna
       urllib3
-      chardet
       certifi
-      idna
-      orjson
-      icoextract
+      pefile
     ]
     ++ [
       cabextract
