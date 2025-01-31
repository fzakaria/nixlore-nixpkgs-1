From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ietf-cli: 1.27 -> 1.29
Date: Fri, 31 Jan 2025 21:15:57 +0000
Message-ID: <378354.patch.9edba675ac5a@nixpkgs.nixlore.dev>
In-Reply-To: <378354@nixpkgs.nixlore.dev>
References: <378354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378354/commits/9edba675ac5ab6c4b0654936533a609a72c89ba5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ie/ietf-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ie/ietf-cli/package.nix b/pkgs/by-name/ie/ietf-cli/package.nix
index 672550b6baff..6ba05bb2bd4a 100644
--- a/pkgs/by-name/ie/ietf-cli/package.nix
+++ b/pkgs/by-name/ie/ietf-cli/package.nix
@@ -7,14 +7,14 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   name = "ietf-cli";
-  version = "1.27";
+  version = "1.29";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "paulehoffman";
     repo = "ietf-cli";
     tag = version;
-    hash = "sha256-D62E0aHVwB2e+3ZNNMOB2E93Q2WKhbWrYtnH76ZOepM=";
+    hash = "sha256-xpwUUyTq/8WOUjssNkXOvxBYPgL7pmVVPz6abKetVc8=";
   };
   buildInputs = [ rsync ];
 
