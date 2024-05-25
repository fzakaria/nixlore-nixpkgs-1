From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixd: 2.1.2 -> 2.2.0
Date: Sat, 25 May 2024 13:46:40 +0000
Message-ID: <314596.patch.70ef455198c0@nixpkgs.nixlore.dev>
In-Reply-To: <314596@nixpkgs.nixlore.dev>
References: <314596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314596/commits/70ef455198c0aa8af35726608f94e5655918cc75
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nix-community/nixd/releases/tag/2.2.0
---
 pkgs/by-name/ni/nixd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixd/package.nix b/pkgs/by-name/ni/nixd/package.nix
index b295b0b3fc94..ff12f8ad0e1f 100644
--- a/pkgs/by-name/ni/nixd/package.nix
+++ b/pkgs/by-name/ni/nixd/package.nix
@@ -24,13 +24,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nixd";
-  version = "2.1.2";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nixd";
     rev = finalAttrs.version;
-    hash = "sha256-A6hoZ4fbWxd7Mx+r3e1HEw2IPaAn4WcMEIocy/ZCz28=";
+    hash = "sha256-/8Ty1I130vWFidedt+WEaaFHS/zMFVu9vpq4Z3EBjGw=";
   };
 
   mesonBuildType = "release";
