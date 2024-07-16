From: "Olivier Lasne" <lasneolivier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hextazy: updated to 0.4, and updated github owner
Date: Tue, 16 Jul 2024 07:36:40 +0000
Message-ID: <327591.patch.3a23e395064c@nixpkgs.nixlore.dev>
In-Reply-To: <327591@nixpkgs.nixlore.dev>
References: <327591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327591/commits/3a23e395064cb3a9fc63ae7d818f11f5c8f93747
X-GitHub-Login: 0xfalafel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hextazy/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/hextazy/package.nix b/pkgs/by-name/he/hextazy/package.nix
index d67f5cf25e66..a8f4b2ba55b9 100644
--- a/pkgs/by-name/he/hextazy/package.nix
+++ b/pkgs/by-name/he/hextazy/package.nix
@@ -7,21 +7,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "hextazy";
-  version = "0.2";
+  version = "0.4";
 
   src = fetchFromGitHub {
-    owner = "faelian";
+    owner = "0xfalafel";
     repo = "hextazy";
     rev = "${version}";
-    hash = "sha256-e1uoKMejdTz8KH7uFkZ9YCE1WTwaxCZjcxh4g2ermNY=";
+    hash = "sha256-5ZT6oXG3dWJ8vPX0oieWQsYJQYCTwtlb1B8kmGlLv0k=";
   };
 
-  cargoHash = "sha256-5Z+ptr1JmeiP4hK8k+M1d189I0X53/jRUEFwgWGK3xQ=";
+  cargoHash = "sha256-n1HvkWNbHU8UUlqsCnuKESKQznk1WTe6eQiUJjVVXYE=";
 
   meta = {
     description = "TUI hexeditor in Rust with colored bytes";
-    homepage = "https://github.com/faelian/hextazy";
-    changelog = "https://github.com/faelian/hextazy/releases/tags/${src.rev}";
+    homepage = "https://github.com/0xfalafel/hextazy";
+    changelog = "https://github.com/0xfalafel/hextazy/releases/tags/${src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ akechishiro ];
     mainProgram = "hextazy";
