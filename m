From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pretix: relax django-boostrap3 constraint
Date: Mon, 03 Mar 2025 02:12:38 +0000
Message-ID: <386557.patch.ff57751a72e6@nixpkgs.nixlore.dev>
In-Reply-To: <386557@nixpkgs.nixlore.dev>
References: <386557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386557/commits/ff57751a72e65c815e2bd6ea15c9a227a211e62b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No relevant code changes in the new upstream release.
---
 pkgs/by-name/pr/pretix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 772235065416..db4805612854 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -92,6 +92,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "beautifulsoup4"
+    "django-bootstrap3"
     "django-phonenumber-field"
     "dnspython"
     "drf_ujson2"
