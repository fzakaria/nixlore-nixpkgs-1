From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmsd-tng: 2.6.2 -> 2.6.3
Date: Sun, 02 Feb 2025 02:26:34 +0000
Message-ID: <378709.patch.7131816cd76e@nixpkgs.nixlore.dev>
In-Reply-To: <378709@nixpkgs.nixlore.dev>
References: <378709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378709/commits/7131816cd76e6c1a8fb1a2efa3a805282e656823
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmsd-tng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmsd-tng/package.nix b/pkgs/by-name/mm/mmsd-tng/package.nix
index c302df75779b..ae58cd813cff 100644
--- a/pkgs/by-name/mm/mmsd-tng/package.nix
+++ b/pkgs/by-name/mm/mmsd-tng/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmsd-tng";
-  version = "2.6.2";
+  version = "2.6.3";
 
   src = fetchFromGitLab {
     owner = "kop316";
     repo = "mmsd";
     rev = finalAttrs.version;
-    hash = "sha256-iusA5SXBulROBG6SmlYfw/FczLMnNeBb398+9cYx/A0=";
+    hash = "sha256-kXl+T5A8Qw0PmJ47sned8dzTIYUmaWc8w6X6BLEdLIg=";
   };
 
   nativeBuildInputs = [
