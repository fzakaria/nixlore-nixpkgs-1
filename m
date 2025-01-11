From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.aubio: update meta
Date: Sat, 11 Jan 2025 21:39:57 +0000
Message-ID: <373043.patch.f4bb0042d915@nixpkgs.nixlore.dev>
In-Reply-To: <373043@nixpkgs.nixlore.dev>
References: <373043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373043/commits/f4bb0042d915fa0c2b61a1855d06f90c2e74a33f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog
- specify license
---
 pkgs/development/python-modules/aubio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aubio/default.nix b/pkgs/development/python-modules/aubio/default.nix
index 64b89bb1897f..16f7d663ee2f 100644
--- a/pkgs/development/python-modules/aubio/default.nix
+++ b/pkgs/development/python-modules/aubio/default.nix
@@ -52,7 +52,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library for audio and music analysis";
     homepage = "https://aubio.org";
-    license = licenses.gpl3;
+    changelog = "https://github.com/aubio/aubio/blob/${version}/ChangeLog";
+    license = licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
