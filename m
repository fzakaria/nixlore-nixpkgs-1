From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.type-infer: add required dep py3langid
Date: Wed, 08 May 2024 12:36:50 +0000
Message-ID: <310095.patch.8d2671255151@nixpkgs.nixlore.dev>
In-Reply-To: <310095@nixpkgs.nixlore.dev>
References: <310095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310095/commits/8d26712551512a758f5606d852650145839be01f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/type-infer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
index 1e1021503100..b94b06e8a1cb 100644
--- a/pkgs/development/python-modules/type-infer/default.nix
+++ b/pkgs/development/python-modules/type-infer/default.nix
@@ -10,6 +10,7 @@
 , numpy
 , pandas
 , psutil
+, py3langid
 , python-dateutil
 , scipy
 , toml
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     numpy
     pandas
     psutil
+    py3langid
     python-dateutil
     scipy
     toml
