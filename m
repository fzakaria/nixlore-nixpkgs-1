From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmpc: 0.4.0 -> 0.5.0
Date: Tue, 22 Oct 2024 01:51:56 +0000
Message-ID: <350386.patch.491246049d53@nixpkgs.nixlore.dev>
In-Reply-To: <350386@nixpkgs.nixlore.dev>
References: <350386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350386/commits/491246049d53c032a7dc1dd1bb22897d2202ca58
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index 6efe7b07a43a..e7affbb9ba6a 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rmpc";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "mierak";
     repo = "rmpc";
     rev = "v${version}";
-    hash = "sha256-eWscMWOjTGmFCNGwf/6lMU0JbULC7/AFCPbznGQYRQI=";
+    hash = "sha256-/VjGABgscTBXcrvbLPlVaenUUpyKkGmx+W0LCBwWZug=";
   };
 
-  cargoHash = "sha256-PieGA8/C7d8Q5rdu7oRdVuCLNhwGp5LZYz/rM4agqng=";
+  cargoHash = "sha256-RSPr6pQ/8Esm/hh7TCvAOtj8tyVuxodZb44mOYBItpw=";
 
   nativeBuildInputs = [
     installShellFiles
