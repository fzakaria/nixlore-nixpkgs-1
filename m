From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lparchive2epub: 1.2.4 -> 1.3.2
Date: Fri, 16 May 2025 01:11:20 +0000
Message-ID: <407494.patch.751a5af9cee0@nixpkgs.nixlore.dev>
In-Reply-To: <407494@nixpkgs.nixlore.dev>
References: <407494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407494/commits/751a5af9cee0f0cf8ee4f183b2cb731059880774
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lparchive2epub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lp/lparchive2epub/package.nix b/pkgs/by-name/lp/lparchive2epub/package.nix
index e7024017bacc..f2727f445cd6 100644
--- a/pkgs/by-name/lp/lparchive2epub/package.nix
+++ b/pkgs/by-name/lp/lparchive2epub/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "lparchive2epub";
-  version = "1.2.4";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Arwalk";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-z8/cIevqPKo7Eukk4WVxgSjzO1EYUYWD8orAdUKR8z8=";
+    tag = "v${version}";
+    hash = "sha256-h1i/p14Zzzr0SK+OjcCnXpsVjJl7mrbeLJ5JlnA0wPU=";
   };
 
   build-system = with python3Packages; [ poetry-core ];
