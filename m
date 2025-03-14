From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freebsd.libbsdxml: split debug output
Date: Fri, 14 Mar 2025 00:42:55 +0000
Message-ID: <389696.patch.97b2789fc52d@nixpkgs.nixlore.dev>
In-Reply-To: <389696@nixpkgs.nixlore.dev>
References: <389696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389696/commits/97b2789fc52ddfecdc3579f4af1cc0078455ab23
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libbsdxml.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libbsdxml.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libbsdxml.nix
index 333e4048c837..fe432578d0ca 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libbsdxml.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libbsdxml.nix
@@ -3,4 +3,8 @@ mkDerivation {
   path = "lib/libexpat";
   extraPaths = [ "contrib/expat" ];
   buildInputs = [ ];
+  outputs = [
+    "out"
+    "debug"
+  ];
 }
