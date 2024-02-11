From: "evils" <30512529+evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/liquidctl/default.nix
Date: Sun, 11 Feb 2024 17:17:10 +0000
Message-ID: <288085.patch.0aa480f30ac1@nixpkgs.nixlore.dev>
In-Reply-To: <288085@nixpkgs.nixlore.dev>
References: <288085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288085/commits/0aa480f30ac192ab4bb41c0507e05a82f73fc278
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Scott <github@humanleg.org.uk>
---
 pkgs/development/python-modules/liquidctl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
index 933c9818e0d0..94a232ef5659 100644
--- a/pkgs/development/python-modules/liquidctl/default.nix
+++ b/pkgs/development/python-modules/liquidctl/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage rec {
 
   patches = [
     (fetchpatch {
+      name = "tests-pillow-10.2.0-compat.patch";
       url = "https://github.com/liquidctl/liquidctl/commit/c50afa4e610bd2e268e85c347e2644794c817a78.diff";
       hash = "sha256-1cKk3drl3RybHmnPXdlJoeYK6UDz25jHSS2YS/XLHIY=";
     })
