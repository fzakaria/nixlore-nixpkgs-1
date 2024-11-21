From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilla: 1.3.0 -> 1.3.1
Date: Thu, 21 Nov 2024 08:22:36 +0000
Message-ID: <357813.patch.85872d7fe690@nixpkgs.nixlore.dev>
In-Reply-To: <357813@nixpkgs.nixlore.dev>
References: <357813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357813/commits/85872d7fe6904c8e7b47107924f2877ce0f017cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/edoardottt/scilla/compare/refs/tags/v1.3.0...v1.3.1

Changelog: https://github.com/edoardottt/scilla/releases/tag/v1.3.1
---
 pkgs/by-name/sc/scilla/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scilla/package.nix b/pkgs/by-name/sc/scilla/package.nix
index 24daa9f386c7..77aeeae08e5e 100644
--- a/pkgs/by-name/sc/scilla/package.nix
+++ b/pkgs/by-name/sc/scilla/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "scilla";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "edoardottt";
     repo = "scilla";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ms52ii2cbZSZtcyxhVN+FbGP6hysoLvS7XwdPqxYymU=";
+    hash = "sha256-V6QJqjuVLE6jpwv4XbsdPx8kpfTRjV4QH5O6lng9+h4=";
   };
 
-  vendorHash = "sha256-tOg4T9yQm1aj5G89lUeRUTxi4YrwpRi5KDcpWw4TimY=";
+  vendorHash = "sha256-yTsiEA6NI2atN1VrclwVe1xz7CEFfcuRt4yMuz2CFog=";
 
   ldflags = [
     "-w"
