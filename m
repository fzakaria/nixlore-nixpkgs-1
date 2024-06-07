From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.rtslib: set platform to Linux
Date: Fri, 07 Jun 2024 05:02:26 +0000
Message-ID: <317914.patch.628548bd756a@nixpkgs.nixlore.dev>
In-Reply-To: <317914@nixpkgs.nixlore.dev>
References: <317914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317914/commits/628548bd756a573db2582b828952bb787a6771e7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library is linux specific.

(cherry picked from commit de8e7e2f8f5ca035defd263fd2541daf79bc15c6)
---
 pkgs/development/python-modules/rtslib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
index 23ec07248994..5be26edebbfa 100644
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ b/pkgs/development/python-modules/rtslib/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     mainProgram = "targetctl";
     homepage = "https://github.com/open-iscsi/rtslib-fb";
     license = licenses.asl20;
+    platforms = platforms.linux;
   };
 }
