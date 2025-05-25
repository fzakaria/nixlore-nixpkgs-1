From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.softlayer: remove unused dependency
Date: Sun, 25 May 2025 19:13:27 +0000
Message-ID: <410898.patch.a002df160c43@nixpkgs.nixlore.dev>
In-Reply-To: <410898@nixpkgs.nixlore.dev>
References: <410898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410898/commits/a002df160c43ed73d27e55c6c6ff599ee5d430ac
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/softlayer/softlayer-python/blob/85255be090414bfded09e6c2a36fb2d679369e87/CHANGELOG.md?plain=1#L162
---
 pkgs/development/python-modules/softlayer/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index 1ff4abf9a06d..1d188cd39cde 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -11,7 +11,6 @@
   click,
   prettytable,
   prompt-toolkit,
-  ptable,
   pygments,
   requests,
   rich,
@@ -50,7 +49,6 @@ buildPythonPackage rec {
     click
     prettytable
     prompt-toolkit
-    ptable
     pygments
     requests
     rich
