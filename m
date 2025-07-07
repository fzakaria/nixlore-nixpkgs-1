From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bokeh-sampledata: 2024.2 -> 2025.0
Date: Mon, 07 Jul 2025 22:39:07 +0000
Message-ID: <423326.patch.9f2f45a95f6a@nixpkgs.nixlore.dev>
In-Reply-To: <423326@nixpkgs.nixlore.dev>
References: <423326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423326/commits/9f2f45a95f6a6ac9b7daaaf341f939e1410d6b9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bokeh-sampledata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh-sampledata/default.nix b/pkgs/development/python-modules/bokeh-sampledata/default.nix
index e4bba2b69f1c..200fa20c4588 100644
--- a/pkgs/development/python-modules/bokeh-sampledata/default.nix
+++ b/pkgs/development/python-modules/bokeh-sampledata/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "bokeh-sampledata";
-  version = "2024.2";
+  version = "2025.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "bokeh_sampledata";
     inherit version;
-    hash = "sha256-5j2qluedVj7IuE8gZy/+lPkFshRV+rjYPuM05G2jNiQ=";
+    hash = "sha256-a4dK9bh45w8WEzaVrAfhXeOGQvqfrf33I/fUIzOWevQ=";
   };
 
   build-system = [
