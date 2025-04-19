From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glitchtip: remove django-extensions from packageOverrides
Date: Sat, 19 Apr 2025 19:48:21 +0000
Message-ID: <400159.patch.330b4b942ef4@nixpkgs.nixlore.dev>
In-Reply-To: <400159@nixpkgs.nixlore.dev>
References: <400159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400159/commits/330b4b942ef4075870fb21b27c312244f353a4b8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 45f5d403466f..83fe0368f370 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -15,7 +15,6 @@ let
     self = python;
     packageOverrides = final: prev: {
       django = final.django_5;
-      django-extensions = prev.django-extensions.overridePythonAttrs { doCheck = false; };
       symbolic = prev.symbolic.overridePythonAttrs rec {
         version = "10.2.1";
         src = fetchFromGitHub {
