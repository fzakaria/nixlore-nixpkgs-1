From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vectorcode: add python-dotenv to allow use with .env files
Date: Mon, 23 Jun 2025 18:56:03 +0000
Message-ID: <419344.patch.c841e4ba7458@nixpkgs.nixlore.dev>
In-Reply-To: <419344@nixpkgs.nixlore.dev>
References: <419344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419344/commits/c841e4ba74581a9a263a0bfb73b667435ea9b49e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #412043
---
 pkgs/by-name/ve/vectorcode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 2567d4d5e86b..c02fcfe37131 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -77,6 +77,7 @@ python.pkgs.buildPythonApplication rec {
       pathspec
       psutil
       pygments
+      python-dotenv
       sentence-transformers
       shtab
       tabulate
