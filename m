From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapdedup: 1.1 -> 1.2
Date: Mon, 24 Mar 2025 03:39:17 +0000
Message-ID: <392609.patch.c8396690422c@nixpkgs.nixlore.dev>
In-Reply-To: <392609@nixpkgs.nixlore.dev>
References: <392609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392609/commits/c8396690422cfdda8df6aca227a5a69e1e6a86ef
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/quentinsf/IMAPdedup/compare/1.1...1.2
---
 pkgs/by-name/im/imapdedup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imapdedup/package.nix b/pkgs/by-name/im/imapdedup/package.nix
index 84109cebd593..0e66b83b5c11 100644
--- a/pkgs/by-name/im/imapdedup/package.nix
+++ b/pkgs/by-name/im/imapdedup/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "imapdedup";
-  version = "1.1";
+  version = "1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quentinsf";
     repo = "IMAPdedup";
     tag = version;
-    hash = "sha256-s49nnMjX1beZKTrlcjzp0nESIVRb/LZDycpnzz8fG+o=";
+    hash = "sha256-CmWkLz9hdmedUxcojmUVTkPjqpaMmtEeHnF7aglKR+s=";
   };
 
   build-system = with python3Packages; [ hatchling ];
