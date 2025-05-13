From: "clementpoiret" <poiret.clement@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibiman: 0.11.4 -> 0.11.6
Date: Tue, 13 May 2025 07:11:59 +0000
Message-ID: <406689.patch.981bc83eb075@nixpkgs.nixlore.dev>
In-Reply-To: <406689@nixpkgs.nixlore.dev>
References: <406689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406689/commits/981bc83eb075543a04bf3becfd8acd7cd5a800b0
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibiman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
index 5cf56994b93c..5cecc77e6938 100644
--- a/pkgs/by-name/bi/bibiman/package.nix
+++ b/pkgs/by-name/bi/bibiman/package.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "bibiman";
-  version = "0.11.4";
+  version = "0.11.6";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "lukeflo";
     repo = "bibiman";
     tag = "v${version}";
-    hash = "sha256-LYoo3j3On4oCANg0acsyL7knFhOjKW0/zBVyK20knDs=";
+    hash = "sha256-nyONqQmS8MvgMrq6XIuMjc8FkP9wKQu+EVnQUcSAjEo=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-VYG9KshZ4/MIgtwmfJ+sa8PKj9dgPuNgCUgqF+XRiMA=";
+  cargoHash = "sha256-fdUCrf6gdZZtrL93GQMnA+4ZJ8qkjsBKJJN5u4VKE1w=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
