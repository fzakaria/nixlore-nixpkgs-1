From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asc-key-to-qr-code-gif: 0-unstable-2018-06-13 -> 0-unstable-2019-01-27
Date: Sat, 06 Jul 2024 18:22:46 +0000
Message-ID: <325091.patch.5c7eddd332f8@nixpkgs.nixlore.dev>
In-Reply-To: <325091@nixpkgs.nixlore.dev>
References: <325091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325091/commits/5c7eddd332f8e47ea0a5fbf9fc777eace08f45f4
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asc-key-to-qr-code-gif/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asc-key-to-qr-code-gif/package.nix b/pkgs/by-name/as/asc-key-to-qr-code-gif/package.nix
index 32f8517a2b12..e3f879d293af 100644
--- a/pkgs/by-name/as/asc-key-to-qr-code-gif/package.nix
+++ b/pkgs/by-name/as/asc-key-to-qr-code-gif/package.nix
@@ -10,13 +10,13 @@
 assert testQR -> zbar != false;
 stdenvNoCC.mkDerivation {
   pname = "asc-key-to-qr-code-gif";
-  version = "0-unstable-2018-06-13";
+  version = "0-unstable-2019-01-27";
 
   src = fetchFromGitHub {
     owner = "yishilin14";
     repo = "asc-key-to-qr-code-gif";
-    rev = "5b7b239a0089a5269444cbe8a651c99dd43dce3f";
-    sha256 = "0yrc302a2fhbzryb10718ky4fymfcps3lk67ivis1qab5kbp6z8r";
+    rev = "5d36a1bada8646ae0f61b04356e62ba5ef10a1aa";
+    sha256 = "sha256-DwxYgBsioL86WM6KBFJ+DuSJo3/1pwD1Fl156XD98RY=";
   };
 
   dontBuild = true;
