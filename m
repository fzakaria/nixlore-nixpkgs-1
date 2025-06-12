From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.scikit-learn-extra: format
Date: Thu, 12 Jun 2025 18:17:33 +0000
Message-ID: <416213.patch.866252aa3a3e@nixpkgs.nixlore.dev>
In-Reply-To: <416213@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213/commits/866252aa3a3ecb32a2b13794cd7f5fa087521d4e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-learn-extra/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-learn-extra/default.nix b/pkgs/development/python-modules/scikit-learn-extra/default.nix
index 69ecb25c817d..1d7ff13472a6 100644
--- a/pkgs/development/python-modules/scikit-learn-extra/default.nix
+++ b/pkgs/development/python-modules/scikit-learn-extra/default.nix
@@ -42,7 +42,10 @@ buildPythonPackage rec {
     rm -r sklearn_extra
   '';
 
-  pytestFlags = [ "--pyargs" "sklearn_extra" ];
+  pytestFlags = [
+    "--pyargs"
+    "sklearn_extra"
+  ];
   disabledTestPaths = [
     "benchmarks"
     "examples"
