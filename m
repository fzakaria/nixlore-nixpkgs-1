From: "Naser Aleisa" <aleisa.naser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-screenshot: 2023-07-02 -> 2024-09-27
Date: Fri, 20 Dec 2024 05:21:03 +0000
Message-ID: <366720.patch.94fe0f5305b3@nixpkgs.nixlore.dev>
In-Reply-To: <366720@nixpkgs.nixlore.dev>
References: <366720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366720/commits/94fe0f5305b3737804acd05fbc2400cf008c9552
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-screenshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-screenshot/package.nix b/pkgs/by-name/ro/rofi-screenshot/package.nix
index be23fefbc12e..b37ebb5895be 100644
--- a/pkgs/by-name/ro/rofi-screenshot/package.nix
+++ b/pkgs/by-name/ro/rofi-screenshot/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rofi-screenshot";
-  version = "2023-07-02";
+  version = "2024-09-27";
 
   src = fetchFromGitHub {
     owner = "ceuk";
     repo = pname;
-    rev = "365cfa51c6c7deb072d98d7bfd68cf4038bf2737";
-    hash = "sha256-M1cab+2pOjZ2dElMg0Y0ZrIxRE0VwymVwcElgzFrmVs=";
+    rev = "09a07d9c2ff2efbf75b1753bb412f4f8f086708f";
+    hash = "sha256-3UpYdXAX3LD1ZAQ429JkzWWooiBpuf/uPf0CRh5EXd8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
