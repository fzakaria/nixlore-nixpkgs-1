From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python312Packages.python-smarttub: 0.0.37 -> 0.0.38
Date: Sun, 05 Jan 2025 16:53:11 +0000
Message-ID: <371183.patch.b8ce06e5a38f@nixpkgs.nixlore.dev>
In-Reply-To: <371183@nixpkgs.nixlore.dev>
References: <371183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371183/commits/b8ce06e5a38f28d7d7174f564ad04413a9595a3c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mdz/python-smarttub/compare/refs/tags/v0.0.37...v0.0.38
(cherry picked from commit 6dcd9072d5766766456108e64aafe7df361e5d59)
---
 pkgs/development/python-modules/python-smarttub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
index 92f7474feabd..a79b3d75b38b 100644
--- a/pkgs/development/python-modules/python-smarttub/default.nix
+++ b/pkgs/development/python-modules/python-smarttub/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "mdz";
     repo = "python-smarttub";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Dy7Nsq3qhVWb9W6ledD+Gq3fMQ/qLsxGmTBB+AQ5IZc=";
+    hash = "sha256-ErGBOO5aes4Avmt2M6rkZPmjwsCMZdNnLhMDYhlULzU=";
   };
 
   build-system = [ setuptools ];
