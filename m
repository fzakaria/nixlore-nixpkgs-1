From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] searxng: 0-unstable-2025-01-10 -> 0-unstable-2025-02-09
Date: Tue, 11 Feb 2025 14:15:18 +0000
Message-ID: <381174.patch.1d73da80df9d@nixpkgs.nixlore.dev>
In-Reply-To: <381174@nixpkgs.nixlore.dev>
References: <381174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381174/commits/1d73da80df9da1ede88cdd956a2c3e062a16b7a0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 7c6de0157d59..264dc4473f28 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -37,13 +37,13 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2025-01-10";
+    version = "0-unstable-2025-02-09";
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "94a0b415ef587e013df9e7350667b752a3822e90";
-      hash = "sha256-ZeFHsoQXmG2sZXhPY7aRTsAXmFGHNT5ig0c2Hy344vw=";
+      rev = "a1e2b254677a22f1f8968a06564661ac6203c162";
+      hash = "sha256-DrSj1wQUWq9xVuQqt0BZ79JgyRS9qJqg1cdYTIBb1A8=";
     };
 
     postPatch = ''
