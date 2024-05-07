From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.file-read-backwards: 3.0.0 -> 3.1.0
Date: Tue, 07 May 2024 06:53:04 +0000
Message-ID: <309757.patch.132b9976d9c2@nixpkgs.nixlore.dev>
In-Reply-To: <309757@nixpkgs.nixlore.dev>
References: <309757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309757/commits/132b9976d9c2f527d7cb7428877e2e516db1044c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/file-read-backwards/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/file-read-backwards/default.nix b/pkgs/development/python-modules/file-read-backwards/default.nix
index 9317021f4506..40578197a8f6 100644
--- a/pkgs/development/python-modules/file-read-backwards/default.nix
+++ b/pkgs/development/python-modules/file-read-backwards/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   pname = "file-read-backwards";
-  version = "3.0.0";
+  version = "3.1.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "file_read_backwards";
     inherit version;
-    sha256 = "sha256-USw+U0BDUnqPrioLcVGqJV8towPnf9QPfc9CoeCRzCY=";
+    sha256 = "sha256-vQRZO8GTigAyJL5FHV1zXx9EkOHnClaM6NMwu3ZSpoQ=";
   };
 
   nativeCheckInputs = [ mock ];
