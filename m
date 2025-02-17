From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimgo: pin tailwindcss
Date: Mon, 17 Feb 2025 20:56:58 +0000
Message-ID: <382931.patch.7bb85613ab40@nixpkgs.nixlore.dev>
In-Reply-To: <382931@nixpkgs.nixlore.dev>
References: <382931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382931/commits/7bb85613ab4006bb95465a939780dfa42c9cff59
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimgo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
index 9a97990bee56..f28667bbe7db 100644
--- a/pkgs/by-name/ri/rimgo/package.nix
+++ b/pkgs/by-name/ri/rimgo/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitea,
   buildGoModule,
-  tailwindcss,
+  tailwindcss_3,
 }:
 buildGoModule rec {
   pname = "rimgo";
@@ -18,7 +18,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-nk1Pl9K62RjmBUgTlbp3u6cCoiEwpUHavfT3Oy0iyGU=";
 
-  nativeBuildInputs = [ tailwindcss ];
+  nativeBuildInputs = [ tailwindcss_3 ];
 
   preBuild = ''
     tailwindcss -i static/tailwind.css -o static/app.css -m
