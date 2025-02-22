From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfmvoice: 0-unstable-2024-12-11 -> 0-unstable-2025-02-13
Date: Sat, 22 Feb 2025 23:18:15 +0000
Message-ID: <384362.patch.fc74ac9edae5@nixpkgs.nixlore.dev>
In-Reply-To: <384362@nixpkgs.nixlore.dev>
References: <384362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384362/commits/fc74ac9edae542ac6dd0c9f618037992b559c443
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfmvoice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libfmvoice/package.nix b/pkgs/by-name/li/libfmvoice/package.nix
index 4d73a4233849..a5eae8c4057c 100644
--- a/pkgs/by-name/li/libfmvoice/package.nix
+++ b/pkgs/by-name/li/libfmvoice/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfmvoice";
-  version = "0-unstable-2024-12-11";
+  version = "0-unstable-2025-02-13";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "libfmvoice";
-    rev = "896a67d0dab6144d30abb0c5cfbebe483196fed7";
-    hash = "sha256-aquI9mEwAI2agUnuCUSEfxIDkmI1RwQeNQEq/+x/akg=";
+    rev = "b45764b1eb939b2927fab74c0de653b968ffb58d";
+    hash = "sha256-p0XmG2wWryJuPGq0mtQhymrp9qOvZy7qZI3S/3hcO0U=";
   };
 
   outputs = [
