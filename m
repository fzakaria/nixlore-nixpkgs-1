From: "Bas van Dijk" <bas@dfinity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certbot: 2.7.4 -> 2.8.0
Date: Wed, 31 Jan 2024 11:42:45 +0000
Message-ID: <285256.patch.76b188fcc49e@nixpkgs.nixlore.dev>
In-Reply-To: <285256@nixpkgs.nixlore.dev>
References: <285256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285256/commits/76b188fcc49e891587226c3d7605d58ed4001a7d
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes #285252.
---
 pkgs/development/python-modules/certbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index 0689319840e6..8c1710d1790a 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "certbot";
-  version = "2.7.4";
+  version = "2.8.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-BZ7JqAciwbmkpbzR/qZHAraLJWWXNRN3Er4XvfU5kYs=";
+    hash = "sha256-b9YDK//DD66cyvfZzFVIJHxdwvK6/h8ef9mVSQ1diCY=";
   };
 
   sourceRoot = "${src.name}/${pname}";
