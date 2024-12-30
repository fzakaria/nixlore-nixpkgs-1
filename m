From: "Mario Liguori" <76066109+archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evdi: 1.14.7 -> 1.14.8
Date: Mon, 30 Dec 2024 19:50:05 +0000
Message-ID: <369473.patch.6f337bd841ca@nixpkgs.nixlore.dev>
In-Reply-To: <369473@nixpkgs.nixlore.dev>
References: <369473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369473/commits/6f337bd841ca23aa4e408f62fb9f294ba2018ae7
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ae9a84595cf4c53a9d10ffd5030132dbfbca4ae)
---
 pkgs/os-specific/linux/evdi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index e088246ff3de..3805ca9306f7 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "evdi";
-  version = "1.14.7";
+  version = "1.14.8";
 
   src = fetchFromGitHub {
     owner = "DisplayLink";
     repo = "evdi";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-z3GawjaokbmmUC1LihwGSnF3tUp9n/FO+kDiWvBq+mY=";
+    hash = "sha256-57DP8kKsPEK1C5A6QfoZZDmm76pn4SaUKEKu9cicyKI=";
   };
 
   env.NIX_CFLAGS_COMPILE = toString [
