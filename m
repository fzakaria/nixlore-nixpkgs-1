From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0-unstable-2024-12-28 -> 0-unstable-2025-01-08
Date: Fri, 10 Jan 2025 21:27:33 +0000
Message-ID: <372756.patch.9e5127d9e77c@nixpkgs.nixlore.dev>
In-Reply-To: <372756@nixpkgs.nixlore.dev>
References: <372756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372756/commits/9e5127d9e77ca36224fb6964d126ee437ffcc3ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 97a1de282ea3..a71a16d0ebaf 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "exo";
-  version = "0-unstable-2024-12-28";
+  version = "0-unstable-2025-01-08";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
-    rev = "a174c78004e5fc62220dd4e9734e8ad4eaa75e39";
-    hash = "sha256-q68dcAz4QPS5mSuHSlQ3BnXkPzOi+2X2XgKLZs6SKhE=";
+    rev = "bd2e8e7a5a88cc6d5cc0606f7e948b622c4e510b";
+    hash = "sha256-obLRcHGeY09iFvDEUO+cgh2JD75xZ6LYXAblMwr1XFg=";
   };
 
   build-system = with python3Packages; [ setuptools ];
