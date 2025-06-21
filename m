From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.rack: 3.0.10 -> 3.0.18
Date: Sat, 21 Jun 2025 14:39:02 +0000
Message-ID: <418771.patch.fb8569cee38a@nixpkgs.nixlore.dev>
In-Reply-To: <418771@nixpkgs.nixlore.dev>
References: <418771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418771/commits/fb8569cee38ac179a248a1ff4510aff65cc0e5f8
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-46727, CVE-2025-27610, CVE-2025-27111 and CVE-2025-25184.

Changes:
https://github.com/rack/rack/blob/v3.0.18/CHANGELOG.md
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index b6e56fb3299e..f2f5a638f2d6 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3216,10 +3216,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x3mijjklsrlzfmwqp7x58fla7sk8pfwijhk988nmba787r8rf9g";
+      sha256 = "sha256-jvf8FQWxB3oUmjkGK8oDRvPDTmy9/oLVF3M/nZxAyHc=";
       type = "gem";
     };
-    version = "3.0.10";
+    version = "3.0.18";
   };
   rack-protection = {
     dependencies = [
