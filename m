From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.migen: 0.9.2-unstable-2025-02-07 -> 0.9.2-unstable-2025-06-10
Date: Sun, 25 May 2025 08:19:50 +0000
Message-ID: <410735.patch.1e09c914410c@nixpkgs.nixlore.dev>
In-Reply-To: <410735@nixpkgs.nixlore.dev>
References: <410735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410735/commits/1e09c914410c21ea474820d69e9065b40e94546f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/migen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index e77fab6e0e9f..26c560a68519 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage {
   pname = "migen";
-  version = "0.9.2-unstable-2025-02-07";
+  version = "0.9.2-unstable-2025-06-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m-labs";
     repo = "migen";
-    rev = "2828df54594673653a641ab551caf6c6b1bfeee5";
-    hash = "sha256-GproDJowtcgbccsT+I0mObzFhE483shcS8MSszKXwlc=";
+    rev = "6e3a9e150fb006dabc4b55043d3af18dbfecd7e8";
+    hash = "sha256-NshlPiORBHWljSUP5bB7YBxe7k8dW0t8UXOsIq2EK8I=";
   };
 
   nativeBuildInputs = [ setuptools ];
