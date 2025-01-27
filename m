From: "Preston Hager" <preston@hagerfamily.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lintrunner: Use hash to pin the working version
Date: Mon, 27 Jan 2025 20:52:23 +0000
Message-ID: <377405.patch.e0cf4a0edba2@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405/commits/e0cf4a0edba22df46181c6e72c5a39fccd1212ba
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintrunner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
index 3374b2c4e117..4d638a043fe1 100644
--- a/pkgs/by-name/li/lintrunner/package.nix
+++ b/pkgs/by-name/li/lintrunner/package.nix
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "suo";
     repo = "lintrunner";
-    rev = "main";
+    rev = "f05b0a3f56fbc183b11347a2a879e2009fc982b7";
     hash = "sha256-/kNySvqCwfWPRITJEZ+8akQa+ZW7gfo2aOGDyvsRs9E=";
   };
 
