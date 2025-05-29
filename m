From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maliit-keyboard: remove unused pcre dependency
Date: Thu, 29 May 2025 16:26:32 +0000
Message-ID: <412124.patch.738e5abd840d@nixpkgs.nixlore.dev>
In-Reply-To: <412124@nixpkgs.nixlore.dev>
References: <412124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412124/commits/738e5abd840deecb4648692efc72991a736b85d2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/maliit-keyboard/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/maliit-keyboard/default.nix b/pkgs/applications/misc/maliit-keyboard/default.nix
index dd7d60049c46..d3522e47e16a 100644
--- a/pkgs/applications/misc/maliit-keyboard/default.nix
+++ b/pkgs/applications/misc/maliit-keyboard/default.nix
@@ -8,7 +8,6 @@
   libchewing,
   libpinyin,
   maliit-framework,
-  pcre,
   presage,
   qtfeedback,
   qtmultimedia,
@@ -42,7 +41,6 @@ mkDerivation rec {
     libchewing
     libpinyin
     maliit-framework
-    pcre
     presage
     qtfeedback
     qtmultimedia
