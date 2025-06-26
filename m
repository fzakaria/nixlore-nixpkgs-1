From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbonsai: 1.3.1 -> 1.4.2
Date: Thu, 26 Jun 2025 11:36:53 +0000
Message-ID: <420206.patch.7d0294ac07b0@nixpkgs.nixlore.dev>
In-Reply-To: <420206@nixpkgs.nixlore.dev>
References: <420206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420206/commits/7d0294ac07b05f42c483a6175998f12c72678349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbonsai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cb/cbonsai/package.nix b/pkgs/by-name/cb/cbonsai/package.nix
index 9feb1f3ba012..8825467d762a 100644
--- a/pkgs/by-name/cb/cbonsai/package.nix
+++ b/pkgs/by-name/cb/cbonsai/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cbonsai";
-  version = "1.3.1";
+  version = "1.4.2";
 
   src = fetchFromGitLab {
     owner = "jallbrit";
     repo = "cbonsai";
     rev = "v${version}";
-    hash = "sha256-XFK6DiIb8CzVubTnEMkqRW8xZkX/SWjUsrfS+I7LOs8=";
+    hash = "sha256-TZb/5DBdWcl54GoZXxz2xYy9dXq5lmJQsOA3C26tjEU=";
   };
 
   nativeBuildInputs = [
