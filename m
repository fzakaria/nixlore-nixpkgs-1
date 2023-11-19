From: "Anthony" <burning2007@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add pretty name for applied patch
Date: Sun, 19 Nov 2023 17:29:16 +0000
Message-ID: <268540.patch.2ec633e8ae25@nixpkgs.nixlore.dev>
In-Reply-To: <268540@nixpkgs.nixlore.dev>
References: <268540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268540/commits/2ec633e8ae25da628a9bfb06dc1344c452408875
X-GitHub-Login: tribals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Scott <github@humanleg.org.uk>
---
 pkgs/development/python-modules/xkcdpass/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
index 10eea5025117..5b253d3260a8 100644
--- a/pkgs/development/python-modules/xkcdpass/default.nix
+++ b/pkgs/development/python-modules/xkcdpass/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
 
   patches = [
     (fetchpatch {
+      name = "fix-non-deterministic-test.patch";
       url = "https://github.com/redacted/XKCD-password-generator/commit/72d174a82822af1934c94de1b66fd956230142f5.patch";
       hash = "sha256-GES40GHM0+Zx8bRceCy9/fOHJVlWZ7TCLfzhZczjfTE=";
     })
