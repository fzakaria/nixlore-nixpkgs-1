From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] norminette: 3.3.55 -> 3.3.58
Date: Wed, 09 Apr 2025 17:03:50 +0000
Message-ID: <397416.patch.f5652d3cd2cd@nixpkgs.nixlore.dev>
In-Reply-To: <397416@nixpkgs.nixlore.dev>
References: <397416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397416/commits/f5652d3cd2cd0d00d23e8e93a6bf93685a6b071b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norminette/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/norminette/package.nix b/pkgs/by-name/no/norminette/package.nix
index 602297773727..bec1adc9d304 100644
--- a/pkgs/by-name/no/norminette/package.nix
+++ b/pkgs/by-name/no/norminette/package.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "norminette";
-  version = "3.3.55";
+  version = "3.3.58";
 
   src = fetchFromGitHub {
     owner = "42School";
     repo = pname;
     tag = version;
-    hash = "sha256-SaXOUpYEbc2QhZ8aKS+JeJ22MSXZ8HZuRmVQ9fWk7tM=";
+    hash = "sha256-6hBBbfW2PQFb8rcDihvtWK0df7WcvOk0il1E82GOxaU=";
   };
 
   nativeCheckInputs = with python3Packages; [
