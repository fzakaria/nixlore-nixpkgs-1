From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chadwm: fix version string
Date: Thu, 22 Feb 2024 01:18:15 +0000
Message-ID: <290526.patch.0e374ae8f488@nixpkgs.nixlore.dev>
In-Reply-To: <290526@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526/commits/0e374ae8f4886d62d0567a024727d9e8ba46ea37
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/by-name/ch/chadwm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
index 0f84d69739a3..1c68f4bcb369 100644
--- a/pkgs/by-name/ch/chadwm/package.nix
+++ b/pkgs/by-name/ch/chadwm/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   name = "chadwm";
-  version = "unstable-2024-02-14";
+  version = "0-unstable-2024-02-14";
   src = fetchFromGitHub {
     owner = "siduck";
     repo = "chadwm";
