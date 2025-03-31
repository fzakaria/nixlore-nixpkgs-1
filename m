From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sops: 3.10.0 -> 3.10.1
Date: Mon, 31 Mar 2025 18:39:04 +0000
Message-ID: <394976.patch.020e865b7933@nixpkgs.nixlore.dev>
In-Reply-To: <394976@nixpkgs.nixlore.dev>
References: <394976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394976/commits/020e865b79339a405f162d1eab73a61f7b01c974
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No code changes. Just a re-release of 3.10.0

https://github.com/getsops/sops/compare/v3.10.0...v3.10.1
https://github.com/getsops/sops/releases/tag/v3.10.1

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/so/sops/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index 0bfc6df55978..4705134f6b27 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "sops";
-  version = "3.10.0";
+  version = "3.10.1";
 
   src = fetchFromGitHub {
     owner = "getsops";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-NOZvVL4b7+TVlB6iM4HJDa5PHOjvcN0BXDMOHmqg7lU=";
+    hash = "sha256-LdsuN243oQ/L6LYgynb7Kw60alXn5IfUfhY0WaZFVCU=";
   };
 
   vendorHash = "sha256-I+iwimrNdKABZFP2etZTQJAXKigh+0g/Jhip86Cl5Rg=";
