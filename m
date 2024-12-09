From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.jenkins-job-builder: add missing runtime dependency 'packaging'
Date: Mon, 09 Dec 2024 11:09:55 +0000
Message-ID: <363535.patch.99b1068f9488@nixpkgs.nixlore.dev>
In-Reply-To: <363535@nixpkgs.nixlore.dev>
References: <363535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363535/commits/99b1068f9488549f49c6c9569b8f7cf7e913526b
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it runs!
---
 pkgs/development/python-modules/jenkins-job-builder/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index 479abaffd66f..833571d1e034 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   fasteners,
   jinja2,
+  packaging,
   pbr,
   python-jenkins,
   pyyaml,
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   '';
 
   dependencies = [
+    packaging
     pbr
     python-jenkins
     pyyaml
