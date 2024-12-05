From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 11.4.1 -> 11.5.5
Date: Thu, 05 Dec 2024 22:01:29 +0000
Message-ID: <362215.patch.7327a7b5bda2@nixpkgs.nixlore.dev>
In-Reply-To: <362215@nixpkgs.nixlore.dev>
References: <362215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362215/commits/7327a7b5bda200f9f881172596b9832acc76856a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 0aa63c2538f2..2b3f1ca7aea6 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "11.4.1";
+  version = "11.5.5";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     rev = "v${version}";
-    hash = "sha256-0+SuJANPcF7TA5jVRb7MYG5u1mSw2Yk9bq4IWsGA6KU=";
+    hash = "sha256-FD3f2Cba1xN15BloyRQ/m/vDovhN8x0AlfeJk+LGVV4=";
   };
 
   sourceRoot = "${src.name}/Source";
