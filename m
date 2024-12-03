From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmsd-tng: 2.6.1 -> 2.6.2
Date: Tue, 03 Dec 2024 06:48:09 +0000
Message-ID: <361344.patch.8a70db7dc9b8@nixpkgs.nixlore.dev>
In-Reply-To: <361344@nixpkgs.nixlore.dev>
References: <361344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361344/commits/8a70db7dc9b8290b20c095107949acb19ea79004
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmsd-tng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmsd-tng/package.nix b/pkgs/by-name/mm/mmsd-tng/package.nix
index 4e70ac3f899a..c302df75779b 100644
--- a/pkgs/by-name/mm/mmsd-tng/package.nix
+++ b/pkgs/by-name/mm/mmsd-tng/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmsd-tng";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromGitLab {
     owner = "kop316";
     repo = "mmsd";
     rev = finalAttrs.version;
-    hash = "sha256-XornJvKudVeibc40GOQpX/4hINoJTqj3M3WeBEqdLe4=";
+    hash = "sha256-iusA5SXBulROBG6SmlYfw/FczLMnNeBb398+9cYx/A0=";
   };
 
   nativeBuildInputs = [
