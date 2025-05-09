From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby.rubygems: 3.6.6 -> 3.6.8
Date: Fri, 09 May 2025 12:46:03 +0000
Message-ID: <405560.patch.e33f817a1e71@nixpkgs.nixlore.dev>
In-Reply-To: <405560@nixpkgs.nixlore.dev>
References: <405560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405560/commits/e33f817a1e71f8a9bc5a7b1f2390e96e1d350a93
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rubygems/rubygems/blob/v3.6.8/CHANGELOG.md
---
 pkgs/development/interpreters/ruby/rubygems/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
index a77eddf07c78..e921e2977f0e 100644
--- a/pkgs/development/interpreters/ruby/rubygems/default.nix
+++ b/pkgs/development/interpreters/ruby/rubygems/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "rubygems";
-  version = "3.6.6";
+  version = "3.6.8";
 
   src = fetchurl {
     url = "https://rubygems.org/rubygems/rubygems-${version}.tgz";
-    hash = "sha256-tGQv4WWY+5PUDWvN6faSUN68DxMjjK1BCnUFwM90Da0=";
+    hash = "sha256-2lNAtCuj3cXt5Ka5SP+ltAnUjLEZ4pN+J+TAsTv5w5A=";
   };
 
   patches = [
