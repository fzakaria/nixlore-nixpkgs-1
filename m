From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ns-usbloader: 7.1 -> 7.2
Date: Thu, 31 Oct 2024 03:48:19 +0000
Message-ID: <352527.patch.3cef998e3880@nixpkgs.nixlore.dev>
In-Reply-To: <352527@nixpkgs.nixlore.dev>
References: <352527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352527/commits/3cef998e3880128858030cb49ef53bee67a71f13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/ns-usbloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/ns-usbloader/package.nix b/pkgs/by-name/ns/ns-usbloader/package.nix
index e06dd6f3b5d9..0d934b21e797 100644
--- a/pkgs/by-name/ns/ns-usbloader/package.nix
+++ b/pkgs/by-name/ns/ns-usbloader/package.nix
@@ -21,13 +21,13 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "ns-usbloader";
-  version = "7.1";
+  version = "7.2";
 
   src = fetchFromGitHub {
     owner = "developersu";
     repo = "ns-usbloader";
     rev = "v${version}";
-    sha256 = "sha256-gSf5SCIhcUEYGsYssXVGjUweVU+guxOI+lzD3ANr96w=";
+    sha256 = "sha256-nZfAZ+IjoYXEWwH9oOhOQ5TOYUNiAGAqhHRhskyx/Vo=";
   };
 
   patches = [
