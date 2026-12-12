From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-09 -> 2026-12-11
Date: Sat, 12 Dec 2026 09:52:17 +0000
Message-ID: <601226.patch.68a6979e85e3@nixpkgs.nixlore.dev>
In-Reply-To: <601226@nixpkgs.nixlore.dev>
References: <601226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601226/commits/68a6979e85e3ece4ccb48d8fe92007b93c3d35b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-09...2026-12-11
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 4b035f5ffe93..5c8eb46bc063 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-09";
+  version = "2026-12-11";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-5otl+X1vp9BNZldHmTAATKdnqHDdOCUClR/RCnlnDFM=";
+    hash = "sha256-mY66Z2rRtWGdA85PUbXzNJhh7UhZoy9D2vkybKcZadQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
