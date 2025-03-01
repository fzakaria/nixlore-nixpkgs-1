From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: 2.8.0 -> 2.9.0
Date: Sat, 01 Mar 2025 19:50:21 +0000
Message-ID: <386189.patch.f32297ec7229@nixpkgs.nixlore.dev>
In-Reply-To: <386189@nixpkgs.nixlore.dev>
References: <386189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386189/commits/f32297ec7229a0ac7793602aa20d5a898bd457a5
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security update.

Changelog https://pleroma.social/announcements/2025/03/01/pleroma-release-2.9.0/
---
 pkgs/servers/pleroma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index 166c9eccb4f0..9c11864ffdec 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -19,14 +19,14 @@
 
 beamPackages.mixRelease rec {
   pname = "pleroma";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitLab {
     domain = "git.pleroma.social";
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    sha256 = "sha256-8xhBItGl2BvpYB1N1hZbO1xbtYFldUPCiOI4Kvvywaw=";
+    sha256 = "sha256-P+BcPC5TRxJppOFu3hXrse/10ZOU9Yph/GmPTY44CaE=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
