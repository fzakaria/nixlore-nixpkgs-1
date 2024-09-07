From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] lomiri.lomiri-online-accounts: Add lomiri-notes-app
Date: Sat, 07 Sep 2024 22:01:46 +0000
Message-ID: <340391.patch.52e1a5d77a16@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/52e1a5d77a16f724d7c0c5db810b6206f2cc8abd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/development/lomiri-online-accounts/wrapper.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix b/pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix
index 631caf175016..d9fcfa816e7c 100644
--- a/pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix
+++ b/pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix
@@ -2,10 +2,12 @@
   stdenvNoCC,
   lib,
   lndir,
+  lomiri-notes-app,
   lomiri-online-accounts-unwrapped,
   lomiri-online-accounts-plugins,
   wrapQtAppsHook,
   accountsSsoPackages ? [
+    lomiri-notes-app
     lomiri-online-accounts-plugins
   ],
 }:
