From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.starlette-compress: add Zaczero to maintainers
Date: Wed, 02 Jul 2025 06:39:29 +0000
Message-ID: <421692.patch.e0818909dc49@nixpkgs.nixlore.dev>
In-Reply-To: <421692@nixpkgs.nixlore.dev>
References: <421692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421692/commits/e0818909dc4954d6331e9bbe1cef8c870f84bde7
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/starlette-compress/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/starlette-compress/default.nix b/pkgs/development/python-modules/starlette-compress/default.nix
index 970d665ae9a4..29a855d6333a 100644
--- a/pkgs/development/python-modules/starlette-compress/default.nix
+++ b/pkgs/development/python-modules/starlette-compress/default.nix
@@ -48,6 +48,9 @@ buildPythonPackage rec {
     description = "Compression middleware for Starlette - supporting ZStd, Brotli, and GZip";
     homepage = "https://pypi.org/p/starlette-compress";
     license = lib.licenses.bsd0;
-    maintainers = with lib.maintainers; [ wrvsrx ];
+    maintainers = with lib.maintainers; [
+      wrvsrx
+      Zaczero
+    ];
   };
 }
