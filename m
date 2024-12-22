From: "darwincereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Removed Useless imports
Date: Sun, 22 Dec 2024 00:44:39 +0000
Message-ID: <367252.patch.42b32a9ed663@nixpkgs.nixlore.dev>
In-Reply-To: <367252@nixpkgs.nixlore.dev>
References: <367252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367252/commits/42b32a9ed6635031a5957242b7096ab63a6e82e7
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index 2b9093b65ddd..58dced2d903d 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
-  go,
-  imagemagick,
+  buildGoModule
 }:
 buildGoModule rec {
   pname = "ahoy";
