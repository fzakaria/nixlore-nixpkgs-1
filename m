From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] exploitdb: 2025-05-26 -> 2025-05-30
Date: Sun, 22 Jun 2025 15:27:59 +0000
Message-ID: <419021.patch.6626373cf400@nixpkgs.nixlore.dev>
In-Reply-To: <419021@nixpkgs.nixlore.dev>
References: <419021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419021/commits/6626373cf400ea983284fd2d25a88b7387877bc8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/refs/tags/2025-05-26...2025-05-30
(cherry picked from commit e94577ca4af5a566a07a394224f33827a8a4c904)
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 42ba290d79e4..67585f1d7c39 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2025-05-26";
+  version = "2025-05-30";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     rev = "refs/tags/${version}";
-    hash = "sha256-e9a0bzlyqI3lR87X+S9XIVTpEv1a9RxlfKqyk6CsDGU=";
+    hash = "sha256-X90stp4BiHOHoh030eqGeUGiWytF5ryY08/VYEsbnIw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
