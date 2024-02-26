From: "Tobias Stenzel" <ts@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matomo: 4.15.1 -> 4.16.0
Date: Mon, 26 Feb 2024 18:45:17 +0000
Message-ID: <291636.patch.4ddf997bcf28@nixpkgs.nixlore.dev>
In-Reply-To: <291636@nixpkgs.nixlore.dev>
References: <291636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291636/commits/4ddf997bcf280ccec3288d829dd8d4394f60571e
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://matomo.org/changelog/matomo-4-16-0/
(cherry picked from commit 01eba3bcbaa9a60f4b9ed4a325ccd809dda668c6)
---
 pkgs/servers/web-apps/matomo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index bf61cbfa8e91..6d0429f479fa 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -3,8 +3,8 @@
 let
   versions = {
     matomo = {
-      version = "4.15.1";
-      hash = "sha256-XnfiprGLqFQqPk30gcAVLdBZ3pYMSdBPfnicm7V1PSc=";
+      version = "4.16.0";
+      hash = "sha256-OFZT4195WTWw2XNAyGiNixW6hSNKC3IyBpa5kM9PCVk=";
     };
     matomo_5 = {
       version = "5.0.2";
