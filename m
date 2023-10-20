From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exploitdb: 2023-10-14 -> 2023-10-19
Date: Fri, 20 Oct 2023 06:58:30 +0000
Message-ID: <262208.patch.ae0dbfa15a00@nixpkgs.nixlore.dev>
In-Reply-To: <262208@nixpkgs.nixlore.dev>
References: <262208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262208/commits/ae0dbfa15a00efe241d1680efaed951ab0d59213
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/refs/tags/2023-10-14...2023-10-19
---
 pkgs/tools/security/exploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index 7f0b22d44581..27f08490897e 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2023-10-14";
+  version = "2023-10-19";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-Hhk7P6mUDxTGeAq1qbtCPV0Npm7ab/F++Q0cL5rJifc=";
+    hash = "sha256-POsrr7TDEwSuEX5KcHu4CtS53DPUpDH2TcWh/ZN0JwQ=";
   };
 
   nativeBuildInputs = [
