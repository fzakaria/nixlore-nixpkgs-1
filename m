From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatmcp: 0.0.45 -> 0.0.49
Date: Sat, 17 May 2025 19:26:17 +0000
Message-ID: <408101.patch.a3b561143b25@nixpkgs.nixlore.dev>
In-Reply-To: <408101@nixpkgs.nixlore.dev>
References: <408101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408101/commits/a3b561143b255d75e5ce4a3ae6982aaae0ecd024
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatmcp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatmcp/package.nix b/pkgs/by-name/ch/chatmcp/package.nix
index deb337f38741..68ac45f889bf 100644
--- a/pkgs/by-name/ch/chatmcp/package.nix
+++ b/pkgs/by-name/ch/chatmcp/package.nix
@@ -14,13 +14,13 @@
 
 flutter329.buildFlutterApplication rec {
   pname = "chatmcp";
-  version = "0.0.45";
+  version = "0.0.49";
 
   src = fetchFromGitHub {
     owner = "daodao97";
     repo = "chatmcp";
     tag = "v${version}";
-    hash = "sha256-UeQ0J30d/8jOWgpJRH0E5fyq5mPJpMyihEYmKYj/Hmg=";
+    hash = "sha256-wIOg2ESJHgH+NYLSh3o0OImWGhothdh2Rwew0OI2QCM=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
