From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxionary: 1.1.4 -> 1.2.0
Date: Tue, 08 Apr 2025 23:52:21 +0000
Message-ID: <397243.patch.f84c9b246351@nixpkgs.nixlore.dev>
In-Reply-To: <397243@nixpkgs.nixlore.dev>
References: <397243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397243/commits/f84c9b2463517d75dd81efefe42054705012cdf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxionary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
index a4de07a41b84..16fedc05404f 100644
--- a/pkgs/by-name/di/dioxionary/package.nix
+++ b/pkgs/by-name/di/dioxionary/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dioxionary";
-  version = "1.1.4";
+  version = "1.2.0";
   src = fetchFromGitHub {
     owner = "vaaandark";
     repo = "dioxionary";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7Kex5o518L7v5EAhlr4BGoT7LynTe5JmDU8Urn0H3vA=";
+    hash = "sha256-xIieWhT/a5dZ+UPfsMWtgwru5nkUdzr8/0pOiqCSnqo=";
     # enable fetchSubmodules since the tests require dictionaries from the submodules
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-3Cny2OtEoevlUilL0/xtYbyHcuBsFGEFZG6EX35PL+M=";
+  cargoHash = "sha256-YFx8V86awxVUX83bNLHRP6nIBZGHck/0ywriBgVqvxY=";
   useFetchCargoVendor = true;
 
   nativeBuildInputs = [
