From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-touch-detector: 1.12.2 -> 1.12.3
Date: Thu, 09 Jan 2025 00:50:54 +0000
Message-ID: <372257.patch.9906808ffe61@nixpkgs.nixlore.dev>
In-Reply-To: <372257@nixpkgs.nixlore.dev>
References: <372257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372257/commits/9906808ffe6126f308b74a8dcded0b6b17d85723
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubikey-touch-detector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yu/yubikey-touch-detector/package.nix b/pkgs/by-name/yu/yubikey-touch-detector/package.nix
index 9ba1da8af8d2..67e9b71a4c18 100644
--- a/pkgs/by-name/yu/yubikey-touch-detector/package.nix
+++ b/pkgs/by-name/yu/yubikey-touch-detector/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "yubikey-touch-detector";
-  version = "1.12.2";
+  version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "maximbaz";
     repo = "yubikey-touch-detector";
     rev = version;
-    hash = "sha256-vhaJSgQUBYBXfQHHR7cR3zHCZstwRD/jXhqYR1vqMqA=";
+    hash = "sha256-0AvRUukh3Vq1JAmiK4nAmqkZiiNC7L/8RlNSswO7XLE=";
   };
   vendorHash = "sha256-x8Fmhsk6MtgAtLxgH/V3KusM0BXAOaSU+2HULR5boJQ=";
 
