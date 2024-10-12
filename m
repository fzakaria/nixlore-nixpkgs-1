From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mihomo-party: 1.5.1 -> 1.5.2
Date: Sat, 12 Oct 2024 16:16:57 +0000
Message-ID: <348111.patch.7cd81a327afa@nixpkgs.nixlore.dev>
In-Reply-To: <348111@nixpkgs.nixlore.dev>
References: <348111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348111/commits/7cd81a327afa56dddd78dcfc3b4156152fd9a085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 87cba7d8f2c3..6dfdb0ed2c09 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.5.1";
+  version = "1.5.2";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-NY6mpzKUxRlm28lmkR7VCau0jqnRIem2XCqIM8Kxjzc=";
-        aarch64-linux = "sha256-plZEy3cMqrv9GdLnNTj8kIPka8IiMfc+jL0zTsvePeQ=";
+        x86_64-linux = "sha256-Y4eacLSLfUy5mXEb69fnaQuPdmT/4semO616JJMuMxs=";
+        aarch64-linux = "sha256-6eizjF1iQ9PGIFmin5eiwtZhlVCyOSXNCHlB83gLAyU=";
       };
     in
     fetchurl {
