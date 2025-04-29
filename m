From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsigsegv: 2.14 -> 2.15
Date: Tue, 29 Apr 2025 14:37:06 +0000
Message-ID: <402840.patch.e164da51e899@nixpkgs.nixlore.dev>
In-Reply-To: <402840@nixpkgs.nixlore.dev>
References: <402840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402840/commits/e164da51e8992b2915a0358bd3282fa491ba3dc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigsegv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix
index 7f64f4ba0ee2..cd6284d4a549 100644
--- a/pkgs/by-name/li/libsigsegv/package.nix
+++ b/pkgs/by-name/li/libsigsegv/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libsigsegv";
-  version = "2.14";
+  version = "2.15";
 
   src = fetchurl {
     url = "mirror://gnu/libsigsegv/libsigsegv-${version}.tar.gz";
-    sha256 = "sha256-zaw5QYAzZM+BqQhJm+t5wgDq1gtrW0DK0ST9HgbKopU=";
+    sha256 = "sha256-A2hVZgIlyzgXoZD8AOZ2TOeDYFG6y0jTXiZES4wXKdk=";
   };
 
   patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else null;
