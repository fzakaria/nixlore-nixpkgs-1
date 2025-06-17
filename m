From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-stdaux: 1.5.0 -> 1.6.0
Date: Tue, 17 Jun 2025 13:15:04 +0000
Message-ID: <417533.patch.6eb8af48a6aa@nixpkgs.nixlore.dev>
In-Reply-To: <417533@nixpkgs.nixlore.dev>
References: <417533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417533/commits/6eb8af48a6aa21c9319ef0ab0c4ba64f576014fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-stdaux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-stdaux/package.nix b/pkgs/by-name/c-/c-stdaux/package.nix
index d677c74f4038..fee94220cdb0 100644
--- a/pkgs/by-name/c-/c-stdaux/package.nix
+++ b/pkgs/by-name/c-/c-stdaux/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "c-stdaux";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "c-util";
     repo = "c-stdaux";
     tag = "v${version}";
-    hash = "sha256-MsnuEyVCmOIr/q6I1qyPsNXp48jxIEcXoYLHbOAZtW0=";
+    hash = "sha256-/15lop+WUkTW9v9h7BBdwRSpJgcBXaJNtMM7LXgcQE4=";
   };
 
   nativeBuildInputs = [
