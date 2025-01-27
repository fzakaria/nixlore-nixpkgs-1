From: "Preston Hager" <preston@hagerfamily.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lintrunner: Added BSD3 license to package defintion
Date: Mon, 27 Jan 2025 20:52:24 +0000
Message-ID: <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405/commits/129c4bfbbc5e669ce3a55e226c63d4a370b33da3
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintrunner/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
index 4d638a043fe1..4fa26737f39d 100644
--- a/pkgs/by-name/li/lintrunner/package.nix
+++ b/pkgs/by-name/li/lintrunner/package.nix
@@ -43,7 +43,10 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/suo/lintrunner";
     changelog = "https://github.com/suo/lintrunner/releases/tag/v${version}";
     mainProgram = "lintrunner";
-    license = lib.licenses.mit;
+    license = [
+      lib.licenses.mit
+      lib.licenses.bsd3
+    ];
     maintainers = with lib.maintainers; [ prestonhager ];
   };
 }
