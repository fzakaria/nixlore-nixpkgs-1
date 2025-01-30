From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ethereum: 1.14.12 -> 1.14.13
Date: Thu, 30 Jan 2025 15:22:42 +0000
Message-ID: <378011.patch.ae8994a32fef@nixpkgs.nixlore.dev>
In-Reply-To: <378011@nixpkgs.nixlore.dev>
References: <378011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378011/commits/ae8994a32fef8ce3244cf495b6fdefc1ca0fc100
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-ethereum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-ethereum/package.nix b/pkgs/by-name/go/go-ethereum/package.nix
index 2f54653f4a5d..bd9a740f73d4 100644
--- a/pkgs/by-name/go/go-ethereum/package.nix
+++ b/pkgs/by-name/go/go-ethereum/package.nix
@@ -18,13 +18,13 @@ let
 in
 buildGoModule rec {
   pname = "go-ethereum";
-  version = "1.14.12";
+  version = "1.14.13";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-s1BSFTjqro3gFyKphU8FdpjViKyyZc0bt1m+lzkAcBU=";
+    hash = "sha256-oJe+V11WArXVmoIC7nYN6oKc0VoHtRtelidyb3v6skI=";
   };
 
   proxyVendor = true;
