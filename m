From: "purpole" <101905225+purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccmhunter: 1.0.6-unstable-2024-10-30 -> 1.0.8
Date: Wed, 12 Mar 2025 17:48:42 +0000
Message-ID: <389297.patch.e53bd85882bd@nixpkgs.nixlore.dev>
In-Reply-To: <389297@nixpkgs.nixlore.dev>
References: <389297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389297/commits/e53bd85882bd385ce705c60f1d4d8aa24d252d61
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index 62ced9ce2af8..fd2fefbae28e 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "sccmhunter";
-  version = "1.0.6-unstable-2024-11-07";
+  version = "1.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garrettfoster13";
     repo = "sccmhunter";
-    rev = "33c23f0d71e48127a0b03b06a019148df71049ef";
-    hash = "sha256-mU3GKgX8gcuJ+YT3xL0/dDds34uhFD+Rc3m15W7zoKc=";
+    rev = "v.1.0.8";
+    hash = "sha256-WCrC9YdiTx1qwsnylFK/6pjdwErimjcsJ0gSHegvkzo=";
   };
 
   build-system = with python3Packages; [
