From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] octodns-providers.bind: remove wheel
Date: Tue, 16 Jan 2024 23:13:25 +0000
Message-ID: <281417.patch.41f479b9ef9e@nixpkgs.nixlore.dev>
In-Reply-To: <281417@nixpkgs.nixlore.dev>
References: <281417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281417/commits/41f479b9ef9e36831f7baba2b25cb32f99607d1f
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/octodns/providers/bind/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/octodns/providers/bind/default.nix b/pkgs/tools/networking/octodns/providers/bind/default.nix
index 46631ebd8e15..f615c9a1eed3 100644
--- a/pkgs/tools/networking/octodns/providers/bind/default.nix
+++ b/pkgs/tools/networking/octodns/providers/bind/default.nix
@@ -6,7 +6,6 @@
 , pythonOlder
 , dnspython
 , setuptools
-, wheel
 }:
 
 buildPythonPackage rec {
@@ -25,7 +24,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     setuptools
-    wheel
   ];
 
   propagatedBuildInputs = [
