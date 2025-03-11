From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] totp-cli: 1.8.8 -> 1.9.2
Date: Tue, 11 Mar 2025 19:07:38 +0000
Message-ID: <389053.patch.64c34d596786@nixpkgs.nixlore.dev>
In-Reply-To: <389053@nixpkgs.nixlore.dev>
References: <389053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389053/commits/64c34d596786d4938d064fea337d1e9a48da41ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/totp-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/totp-cli/package.nix b/pkgs/by-name/to/totp-cli/package.nix
index be1de60008ca..8d61ba65aae8 100644
--- a/pkgs/by-name/to/totp-cli/package.nix
+++ b/pkgs/by-name/to/totp-cli/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "totp-cli";
-  version = "1.8.8";
+  version = "1.9.2";
 in
 buildGoModule {
   inherit pname version;
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "yitsushi";
     repo = "totp-cli";
     tag = "v${version}";
-    hash = "sha256-aYTOtel7ZPDNF8/3mpk/dchBHzoA3ZDnViidQ/N9+As=";
+    hash = "sha256-JPS4LXEgFM+RJhJG9w/SmEYmq6kILie139UrFGyZ2q0=";
   };
 
-  vendorHash = "sha256-yicJjDFdvQ9EEF37pn3wHuLTVzpmBC8DwexgX7lGmh0=";
+  vendorHash = "sha256-GulRmDKatbu4N29Th4rUiVSvvg4hhepyx5X8TLLJ9kQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
