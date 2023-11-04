From: "Swastik" <swstkbaranwal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maintainers: add delta231
Date: Sat, 04 Nov 2023 20:15:26 +0000
Message-ID: <265516.patch.1bce16d06e9e@nixpkgs.nixlore.dev>
In-Reply-To: <265516@nixpkgs.nixlore.dev>
References: <265516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265516/commits/1bce16d06e9ec8f3ff69ae50247c33f8b7ec249e
X-GitHub-Login: Delta456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 6 ++++++
 pkgs/development/compilers/vlang/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 876c7531a992..f634e83c6130 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4209,6 +4209,12 @@
     githubId = 12224254;
     name = "Delta";
   };
+  delta231 = {
+    email = "swstkbaranwal@gmail.com";
+    github = "Delta456";
+    githubId = 28479139;
+    name = "Swastik Baranwal";
+  };
   deltadelta = {
     email = "contact@libellules.eu";
     name = "Dara Ly";
diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 2a8ea72b9f5b..60aa48d722f2 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation {
     homepage = "https://vlang.io/";
     description = "Simple, fast, safe, compiled language for developing maintainable software";
     license = licenses.mit;
-    maintainers = with maintainers; [ Madouura delta231 ];
+    maintainers = with maintainers; [ Madouura ];
     mainProgram = "v";
     platforms = platforms.all;
   };
