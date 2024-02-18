From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exploitdb: 2024-02-16 -> 2024-02-17
Date: Sun, 18 Feb 2024 09:05:27 +0000
Message-ID: <289697.patch.25b85780d26a@nixpkgs.nixlore.dev>
In-Reply-To: <289697@nixpkgs.nixlore.dev>
References: <289697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289697/commits/25b85780d26a771e38b111bdf5392a08d0d4e4f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/refs/tags/2024-02-16...2024-02-17
---
 pkgs/tools/security/exploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index ff6173f643c7..2b416ae08cad 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2024-02-16";
+  version = "2024-02-17";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-9kzGnWB0JYdftBKRAivDdhn1BBePVltjbel0FrcAHFw=";
+    hash = "sha256-rOhNN/kdwAtSq27P1vpTG/nLSyID/OKrPbDQOxdbgIw=";
   };
 
   nativeBuildInputs = [
