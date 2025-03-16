From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revpfw3: 0.4.3 -> 0.5.0
Date: Sun, 16 Mar 2025 22:21:28 +0000
Message-ID: <390513.patch.db4b072c701e@nixpkgs.nixlore.dev>
In-Reply-To: <390513@nixpkgs.nixlore.dev>
References: <390513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390513/commits/db4b072c701e06b51fef15f91aed74050166ada6
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revpfw3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/revpfw3/package.nix b/pkgs/by-name/re/revpfw3/package.nix
index a32b19c985e7..669597d7557b 100644
--- a/pkgs/by-name/re/revpfw3/package.nix
+++ b/pkgs/by-name/re/revpfw3/package.nix
@@ -6,18 +6,18 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "revpfw3";
-  version = "0.4.3";
+  version = "0.5.0";
 
   passthru.updateScript = nix-update-script { };
 
   src = fetchgit {
     url = "https://git.tudbut.de/tudbut/revpfw3";
     rev = "v${version}";
-    hash = "sha256-7MnYTY/7PWu+VvxABtSLUnJ4FPzd9QCfrUBcSxcXUso=";
+    hash = "sha256-oqBzRpfL5sMxE29HwVXW4rdnf5cfNCn2pUqZiYDhHDk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-2tpaTVCJJ0c4SyBQU2FjGvCYbdNLXxwIXv8O0+Uibrs=";
+  cargoHash = "sha256-F9ngyKWAdm3GyN6cSErtHoMN/u6A3ML7OMFP1QIaH9c=";
 
   meta = {
     description = "Reverse proxy to bypass the need for port forwarding";
