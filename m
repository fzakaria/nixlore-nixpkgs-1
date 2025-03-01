From: "Lucy von Overheidt" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] firefoxpwa: 2.13.3 -> 2.14.1
Date: Sat, 01 Mar 2025 09:52:38 +0000
Message-ID: <386036.patch.df7bff60cf85@nixpkgs.nixlore.dev>
In-Reply-To: <386036@nixpkgs.nixlore.dev>
References: <386036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386036/commits/df7bff60cf85e0256b57fbda2492435de8196c4b
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
index 5e1818a36630..297bc42b47ee 100644
--- a/pkgs/by-name/fi/firefoxpwa/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -28,7 +28,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "firefoxpwa";
-  version = "2.13.3";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "filips123";
