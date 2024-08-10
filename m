From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcxxrt: 4.0.10-unstable-2024-05-26 -> 4.0.10-unstable-2024-08-06
Date: Sat, 10 Aug 2024 21:18:47 +0000
Message-ID: <333772.patch.fb2bcce2f848@nixpkgs.nixlore.dev>
In-Reply-To: <333772@nixpkgs.nixlore.dev>
References: <333772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333772/commits/fb2bcce2f84828c5aca400d12ba66eb89a34bb65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcxxrt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
index 1858ca1e97e9..b1ad3d40eb31 100644
--- a/pkgs/development/libraries/libcxxrt/default.nix
+++ b/pkgs/development/libraries/libcxxrt/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "libcxxrt";
-  version = "4.0.10-unstable-2024-05-26";
+  version = "4.0.10-unstable-2024-08-06";
 
   src = fetchFromGitHub {
     owner = "libcxxrt";
     repo = "libcxxrt";
-    rev = "c62fe9963148f283b2fbb7eb9888785cfb16d77c";
-    sha256 = "XxXH6pE2v6WTh1ATJ7Fgd3SFw49L44YchtMlPKX4kYw=";
+    rev = "7a3ef57f64be0f2f2a156af011adfbe76c7dce74";
+    sha256 = "H4FodZ3fAgkWWE+ZByAOx7Nn0+ujxEobOkeHdE/lI94=";
   };
 
   nativeBuildInputs = [ cmake ];
