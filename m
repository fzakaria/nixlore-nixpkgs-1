From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.python-memcached: 1.59 -> 1.61
Date: Mon, 01 Jan 2024 17:37:32 +0000
Message-ID: <278103.patch.1f17e09e5e8b@nixpkgs.nixlore.dev>
In-Reply-To: <278103@nixpkgs.nixlore.dev>
References: <278103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278103/commits/1f17e09e5e8ba1ab10f8ef2b0f9df9f968f661f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-memcached/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-memcached/default.nix b/pkgs/development/python-modules/python-memcached/default.nix
index 27a9eed537bb..c4dd9270e16a 100644
--- a/pkgs/development/python-modules/python-memcached/default.nix
+++ b/pkgs/development/python-modules/python-memcached/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "python-memcached";
-  version = "1.59";
+  version = "1.61";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "linsomniac";
     repo = "python-memcached";
-    rev = version;
-    hash = "sha256-tHqkwNloPTXOrEGtuDLu1cTw4SKJ4auv8UUbqdNp698=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-7bUCVAmOJ6znVmTZg9AJokOuym07NHL12gZgQ2uhfNo=";
   };
 
   propagatedBuildInputs = [
