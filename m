From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limo: 1.0.9 -> 1.0.10
Date: Sat, 21 Dec 2024 13:12:52 +0000
Message-ID: <367101.patch.c339f5b090b4@nixpkgs.nixlore.dev>
In-Reply-To: <367101@nixpkgs.nixlore.dev>
References: <367101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367101/commits/c339f5b090b4e3e1a20bce0c70c8205ad1071c3e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index ffbd79700933..5d5eb7d50bf1 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "limo";
-  version = "1.0.9";
+  version = "1.0.10";
 
   src = fetchFromGitHub {
     owner = "limo-app";
     repo = "limo";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-ytSlR6JhR7qYT/jCbTthHWc+YOX4AbJs9a4GRdgHj5c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NSlZRFkLq3Ks6h4imDcouyiouKYeY7AK1U6a4CXaaA0=";
   };
 
   patches = lib.optionals (!withUnrar) [
