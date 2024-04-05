From: "Payas Relekar" <payas@relekar.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workout-tracker: 0.10.5 -> 0.11.0
Date: Fri, 05 Apr 2024 18:37:57 +0000
Message-ID: <301903.patch.914ce457a681@nixpkgs.nixlore.dev>
In-Reply-To: <301903@nixpkgs.nixlore.dev>
References: <301903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301903/commits/914ce457a68183b3ebd106d70beb3c5470118d0a
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workout-tracker/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index 43738d4358b2..8e4e3ebb8051 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -3,18 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  ...
 }:
 
 buildGoModule rec {
   pname = "workout-tracker";
-  version = "0.10.5";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "workout-tracker";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ekGaNHysY0lXbB5w6AycnLR9/4dqUp0busCcPPvzSVI=";
+    hash = "sha256-gImAlEDtC+6dn+C6bkZ3wKzSYFf+iDUp5QixP0HMaso=";
   };
 
   vendorHash = null;
