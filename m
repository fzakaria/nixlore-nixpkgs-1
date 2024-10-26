From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamcontroller: 1.5.0-beta.6-unstable-2024-08-13 -> 1.5.0-beta.7
Date: Sat, 26 Oct 2024 21:08:57 +0000
Message-ID: <351526.patch.9057c54f5b0b@nixpkgs.nixlore.dev>
In-Reply-To: <351526@nixpkgs.nixlore.dev>
References: <351526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351526/commits/9057c54f5b0b3ada9a6d6a93eac822c86ea2de8a
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamcontroller/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
index 830bc1229052..71e2a2ee65d1 100644
--- a/pkgs/by-name/st/streamcontroller/package.nix
+++ b/pkgs/by-name/st/streamcontroller/package.nix
@@ -16,15 +16,13 @@
 stdenv.mkDerivation rec {
   pname = "streamcontroller";
 
-  # Note that the latest tagged version (1.5.0-beta.6) includes a python dependency
-  # that doesn't exist anymore, so we package an unstable version instead.
-  version = "1.5.0-beta.6-unstable-2024-08-13";
+  version = "1.5.0-beta.7";
 
   src = fetchFromGitHub {
     repo = "StreamController";
     owner = "StreamController";
-    rev = "dbb6460a69137af192db09d504224ae9f1127cbd";
-    hash = "sha256-+YYzHLRU5MNjF3iaKIDj9k4PVg+vnEZhbc3ZmNI7xyw=";
+    rev = version;
+    hash = "sha256-UBcsA9pAo7fONhk4vYXQU4EgSVKm1D7/7nvL9BaNIgo=";
   };
 
   # The installation method documented upstream
