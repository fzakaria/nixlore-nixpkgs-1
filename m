From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktor-cli: 0.3.1 -> 0.4.0
Date: Tue, 21 Jan 2025 15:39:31 +0000
Message-ID: <375568.patch.7c445692c145@nixpkgs.nixlore.dev>
In-Reply-To: <375568@nixpkgs.nixlore.dev>
References: <375568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375568/commits/7c445692c1457aa1cfaec41bd1744abf66c4e5b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktor-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
index ace71efab245..c96adf551c97 100644
--- a/pkgs/by-name/kt/ktor-cli/package.nix
+++ b/pkgs/by-name/kt/ktor-cli/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "ktor-cli";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "ktorio";
     repo = "ktor-cli";
     tag = version;
-    hash = "sha256-UOO6hoUZazlrP+OJ6WCdY358wnRnAiQHEXrOpN7ZIvU=";
+    hash = "sha256-TGwkGm1Rsg82f6FJeTnhyvfS2MRMe5+DTdxTsOwwb1Q=";
   };
 
   subPackages = "cmd/ktor";
