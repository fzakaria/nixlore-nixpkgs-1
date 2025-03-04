From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: 0-unstable-2025-02-08 -> 0-unstable-2025-03-01
Date: Tue, 04 Mar 2025 02:59:16 +0000
Message-ID: <386902.patch.f861a2468615@nixpkgs.nixlore.dev>
In-Reply-To: <386902@nixpkgs.nixlore.dev>
References: <386902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386902/commits/f861a2468615dd20a50116b8853286d1a0b54597
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencomposite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 72263a013b89..2925787356cc 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "opencomposite";
-  version = "0-unstable-2025-02-08";
+  version = "0-unstable-2025-03-01";
 
   src = fetchFromGitLab {
     owner = "znixian";
     repo = "OpenOVR";
-    rev = "175e3b3a5408ff120bd21036faa703deb57159fc";
+    rev = "578a1a5c57204e7db31299351c8e312ead9ba7c4";
     fetchSubmodules = true;
-    hash = "sha256-kwu8eM/rQBcZfs91loh7QAB46a01F9n5Xm1DmMd53MQ=";
+    hash = "sha256-LTC/RJdi4saj5hVli23GUm+ytKPv/Z94WHlo5s+tMeY=";
   };
 
   nativeBuildInputs = [
