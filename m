From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] play: 0.3.5 -> 0.4.0
Date: Wed, 02 Apr 2025 10:48:06 +0000
Message-ID: <395446.patch.f0a593c942ab@nixpkgs.nixlore.dev>
In-Reply-To: <395446@nixpkgs.nixlore.dev>
References: <395446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395446/commits/f0a593c942ab0c83fd3df7c9dc029a8d66a6b198
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/play/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/play/package.nix b/pkgs/by-name/pl/play/package.nix
index 05fc04534c45..75a34f67a533 100644
--- a/pkgs/by-name/pl/play/package.nix
+++ b/pkgs/by-name/pl/play/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "play";
-  version = "0.3.5";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "paololazzari";
     repo = "play";
     tag = "v${version}";
-    hash = "sha256-31naTjYwCytytKXg9tQo2qx0hVoBwBwL7nVeoAV+/go=";
+    hash = "sha256-0ew8iYpNzSsE4fhAIB7NZYDIJitmpS5npJ74Hp6l0E0=";
   };
 
   vendorHash = "sha256-9eP0rhsgpTttYrBG/BNk/ICtaM+zKNBz2H2cHuTSt30=";
