From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chirp: 0.4.0-unstable-2024-08-06 -> 0.4.0-unstable-2024-08-31
Date: Sun, 01 Sep 2024 07:14:33 +0000
Message-ID: <338754.patch.dc4cf9eb9d1d@nixpkgs.nixlore.dev>
In-Reply-To: <338754@nixpkgs.nixlore.dev>
References: <338754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338754/commits/dc4cf9eb9d1d84523da0bff6d4033b19212a8263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
index 4734ad5efdf3..934b96e2ba85 100644
--- a/pkgs/applications/radio/chirp/default.nix
+++ b/pkgs/applications/radio/chirp/default.nix
@@ -10,13 +10,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chirp";
-  version = "0.4.0-unstable-2024-08-06";
+  version = "0.4.0-unstable-2024-08-31";
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "a8242df7d2bfc888604e26b9dc3e8ad111e02ee2";
-    hash = "sha256-TpTlYRXB1hnpyQ8fL8DQ1mtLW64zDCvtDZXykahfq5U=";
+    rev = "fddaaa00e3baa3c4e854ab88ab46fd3b4ced3a62";
+    hash = "sha256-KPdv8E0ZaLK49H2Q749UaLYIXdiplIKTrbkD7+KTAYg=";
   };
   buildInputs = [
     glib
