From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! fixup! python3.aiotarfile: init at 0.5.1
Date: Sun, 04 Aug 2024 17:25:52 +0000
Message-ID: <332301.patch.65f7c65bc1a1@nixpkgs.nixlore.dev>
In-Reply-To: <332301@nixpkgs.nixlore.dev>
References: <332301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332301/commits/65f7c65bc1a167a99b6673f1df3c8e82aeb534b8
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiotarfile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiotarfile/default.nix b/pkgs/development/python-modules/aiotarfile/default.nix
index 5b7722a3eb7d..cdbbe5aa95bb 100644
--- a/pkgs/development/python-modules/aiotarfile/default.nix
+++ b/pkgs/development/python-modules/aiotarfile/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [ unittestCheckHook ];
-  unittestFlagsArray = [ "tests/" ];  # Not sure why it isn't autodiscovered
+  unittestFlagsArray = [ "tests/" ]; # Not sure why it isn't autodiscovered
 
   pythonImportsCheck = [ "aiotarfile" ];
 
