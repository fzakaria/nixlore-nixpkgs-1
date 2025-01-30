From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-ssh: 0.17.0-unstable-2024-10-15 -> 0.18.0
Date: Thu, 30 Jan 2025 01:09:29 +0000
Message-ID: <377857.patch.1c95d556762d@nixpkgs.nixlore.dev>
In-Reply-To: <377857@nixpkgs.nixlore.dev>
References: <377857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377857/commits/1c95d556762d369d54b5f8d696ed29221185376d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gu/guile-ssh/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gu/guile-ssh/package.nix b/pkgs/by-name/gu/guile-ssh/package.nix
index c77ee9df5cb4..ce35d6a6229b 100644
--- a/pkgs/by-name/gu/guile-ssh/package.nix
+++ b/pkgs/by-name/gu/guile-ssh/package.nix
@@ -13,14 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-ssh";
-  # XXX: using unstable to ensure proper build with libssh 0.11.1 (https://github.com/artyom-poptsov/guile-ssh/issues/42)
-  version = "0.17.0-unstable-2024-10-15";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "artyom-poptsov";
     repo = "guile-ssh";
-    rev = "9336580f92f83bb73041c5374b400144a56b4c35";
-    hash = "sha256-Hwg0xaNSm/SEZfzczjb7o8TJXfzT1mmOk1rJROxahLQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q7P/ehafnDtJhHOAWbswOfztkKHVtEw8OgcXKufVAX4=";
   };
 
   patches = [
