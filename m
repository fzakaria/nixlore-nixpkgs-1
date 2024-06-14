From: "Michal Atlas" <michal_atlas+git@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nyxt.cl-gobject-introspection: update to fix
Date: Fri, 14 Jun 2024 01:11:56 +0000
Message-ID: <319688.patch.28e2d04cf05a@nixpkgs.nixlore.dev>
In-Reply-To: <319688@nixpkgs.nixlore.dev>
References: <319688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319688/commits/28e2d04cf05a65dc20e1d150d5affd6c97bde60e
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream explicitly fixes compatibility with the newest SBCL
---
 pkgs/development/lisp-modules/packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 930ee786d7b2..7afc6cb87137 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -419,8 +419,8 @@ let
         src = pkgs.fetchFromGitHub {
           owner = "andy128k";
           repo = "cl-gobject-introspection";
-          rev = "83beec4492948b52aae4d4152200de5d5c7ac3e9";
-          sha256 = "sha256-g/FwWE+Rzmzm5Y+irvd1AJodbp6kPHJIFOFDPhaRlXc=";
+          rev = "4908a84c16349929b309c50409815ff81fb9b3c4";
+          sha256 = "sha256-krVU5TQsVAbglxXMq29WJriWBIgQDLy1iCvB5iNziEc=";
         };}))
       (cl-webkit2.overrideAttrs (final: prev: {
         src = pkgs.fetchFromGitHub {
