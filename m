From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: unmark as broken
Date: Thu, 16 Jan 2025 21:55:47 +0000
Message-ID: <374388.patch.13d0fb2d97b2@nixpkgs.nixlore.dev>
In-Reply-To: <374388@nixpkgs.nixlore.dev>
References: <374388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374388/commits/13d0fb2d97b2b093bde9d3188ada96197113debd
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 8c0d4f5e3251..81b890dcedde 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -209,7 +209,5 @@ buildPythonPackage rec {
     homepage = "https://beam.apache.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
-    # https://github.com/apache/beam/issues/27221
-    broken = lib.versionAtLeast pandas.version "2";
   };
 }
