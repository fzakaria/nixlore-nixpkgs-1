From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] diffoscope: update doc2txt comment
Date: Mon, 08 Apr 2024 13:06:55 +0000
Message-ID: <302569.patch.9e2322eb1014@nixpkgs.nixlore.dev>
In-Reply-To: <302569@nixpkgs.nixlore.dev>
References: <302569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302569/commits/9e2322eb1014a9d9c1766841d415aa9faf964a7a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/diffoscope/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 725c27920c4d..2d1db6ef434a 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -216,7 +216,7 @@ python3.pkgs.buildPythonApplication rec {
       h5py
       pdfminer-six
       r2pipe
-      # docx2txt, breaks the tests.
+      # docx2txt, nixpkgs packages another project named the same, which does not work
     ])
     # oggvideotools is broken on Darwin, please put it back when it will be fixed?
     ++ lib.optionals stdenv.isLinux [ oggvideotools ]
