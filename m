From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exploitdb: 2025-03-27 -> 2025-03-28
Date: Sat, 29 Mar 2025 08:23:18 +0000
Message-ID: <394214.patch.fcf55bc4f352@nixpkgs.nixlore.dev>
In-Reply-To: <394214@nixpkgs.nixlore.dev>
References: <394214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394214/commits/fcf55bc4f3523be2986bfd79b1cbdb46a10c0cbf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/refs/tags/2025-03-27...2025-03-28
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 8e12caf52d25..5496d0a0c2de 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2025-03-27";
+  version = "2025-03-28";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     rev = "refs/tags/${version}";
-    hash = "sha256-az5BZEWiDknvf0p1/5cbr9sDOVv2SDsXhdzlqtBYaO0=";
+    hash = "sha256-h7jSQznoBZVg5VXjMpZefz7g7/0ogMZqOkwBVX0vuqo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
