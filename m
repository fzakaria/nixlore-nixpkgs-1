From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.universal-silabs-flasher: 0.0.15 -> 0.0.16
Date: Thu, 04 Jan 2024 16:21:25 +0000
Message-ID: <278727.patch.054b95e28da9@nixpkgs.nixlore.dev>
In-Reply-To: <278727@nixpkgs.nixlore.dev>
References: <278727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278727/commits/054b95e28da9734cd6ca4b30fc9dc25654f5bff8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/universal-silabs-flasher/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/universal-silabs-flasher/default.nix b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
index 3872cd5ce2a5..e5c569f1107a 100644
--- a/pkgs/development/python-modules/universal-silabs-flasher/default.nix
+++ b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "universal-silabs-flasher";
-  version = "0.0.15";
+  version = "0.0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NabuCasa";
     repo = "universal-silabs-flasher";
-    rev = "v${version}";
-    hash = "sha256-5hA1i2XzKzQDRrZfOaA6I3X7hU+nSd7HpcHHNIzZO7g=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2R5W24B2Bb6WwIbBE4hWG/bPsWuKchE4XbEh8OpiSu4=";
   };
 
   nativeBuildInputs = [
