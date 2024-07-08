From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/free-proxy/default.nix
Date: Mon, 08 Jul 2024 19:31:37 +0000
Message-ID: <325628.patch.ea7b474a6da1@nixpkgs.nixlore.dev>
In-Reply-To: <325628@nixpkgs.nixlore.dev>
References: <325628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325628/commits/ea7b474a6da19e82f49cb8f035570caeacbb281a
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../development/python-modules/free-proxy/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
index 5f0a4de4d2d2..2fa039f98478 100644
--- a/pkgs/development/python-modules/free-proxy/default.nix
+++ b/pkgs/development/python-modules/free-proxy/default.nix
@@ -1,6 +1,11 @@
-{ lib, fetchPypi, fetchFromGitHub, buildPythonPackage, setuptools,
-#pip-chill,
-lxml, requests, }:
+{ lib,
+  fetchPypi,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  lxml,
+  requests,
+}:
 
 buildPythonPackage rec {
   pname = "free-proxy";
