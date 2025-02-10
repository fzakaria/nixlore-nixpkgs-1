From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/ghome-foyer-api/default.nix
Date: Mon, 10 Feb 2025 02:09:15 +0000
Message-ID: <380790.patch.9dd096c8076b@nixpkgs.nixlore.dev>
In-Reply-To: <380790@nixpkgs.nixlore.dev>
References: <380790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380790/commits/9dd096c8076badf6ddd56f7e2ec0ab8ea76cd067
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghome-foyer-api/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/ghome-foyer-api/default.nix b/pkgs/development/python-modules/ghome-foyer-api/default.nix
index d208b52d850b..d171953e2983 100644
--- a/pkgs/development/python-modules/ghome-foyer-api/default.nix
+++ b/pkgs/development/python-modules/ghome-foyer-api/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-
   grpcio,
   hatchling,
   hatch-vcs,
