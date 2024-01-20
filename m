From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] Fix typo
Date: Sat, 20 Jan 2024 19:31:15 +0000
Message-ID: <282401.patch.21f534a7ec63@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/21f534a7ec630f54e3edc65533ce72b67f4af35f
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as caught by @robert

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/top-level/stage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 013bfc6129cb..2af7f31f1192 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -194,7 +194,7 @@ let
 
     # This maps each entry in lib.systems.examples to its own package set where
     # packages are built and run on that system.  For example,
-    # pkgsNative.x86_64-linux.hello will refer to the "hello" package bult for
+    # pkgsNative.x86_64-linux.hello will refer to the "hello" package built for
     # x86_64-linux.
     #
     # This is essentially the same thing as pkgsCross except for localSystem
