From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar: 1.5.3 -> 1.6.0
Date: Tue, 24 Dec 2024 04:24:50 +0000
Message-ID: <367795.patch.7332711cef59@nixpkgs.nixlore.dev>
In-Reply-To: <367795@nixpkgs.nixlore.dev>
References: <367795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367795/commits/7332711cef59c81020a83c855fa764883175bb82
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index b32e7e33db8f..566a14cce6bb 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "oscar";
-  version = "1.5.3";
+  version = "1.6.0";
 
   src = fetchFromGitLab {
-    owner = "pholy";
+    owner = "CrimsonNape";
     repo = "OSCAR-code";
-    rev = "${version}";
-    hash = "sha256-ukd2pni4qEwWxG4lr8KUliZO/R2eziTTuSvDo8uigxQ=";
+    rev = "v${version}";
+    hash = "sha256-1rHgajjs+Vt9lcqkqKy92pWQLjvAHE10fPUTy8hurw4=";
   };
 
   buildInputs = [
