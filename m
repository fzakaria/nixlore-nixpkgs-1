From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/free-proxy/default.nix
Date: Mon, 08 Jul 2024 19:31:38 +0000
Message-ID: <325628.patch.4ae0d2b8e07c@nixpkgs.nixlore.dev>
In-Reply-To: <325628@nixpkgs.nixlore.dev>
References: <325628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325628/commits/4ae0d2b8e07ced653a512267e6d2cdc0f0d17e5d
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/free-proxy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
index 2fa039f98478..79599e5ccd53 100644
--- a/pkgs/development/python-modules/free-proxy/default.nix
+++ b/pkgs/development/python-modules/free-proxy/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    #pip-chill
     lxml
     requests
   ];
